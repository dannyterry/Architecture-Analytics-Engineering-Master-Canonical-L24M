/* ==============================================================================
   PHASE 2 — ENRICHMENT + FINAL ENRICHED SEGMENTED DATASET (CSV #2)
   Requires Phase 1 already built: core.base_metrics exists and is accepted.
   Output: final_enriched_segmented_l24m.csv
   =========================================================================== */

\set ON_ERROR_STOP on
BEGIN;

-- =========================
-- DSBS CLEAN (Required fields + contactos)
-- =========================
DROP TABLE IF EXISTS staging.dsbs_clean CASCADE;
CREATE TABLE staging.dsbs_clean AS
WITH base AS (
  SELECT
    LEFT(UPPER(regexp_replace(d."UEI (Unique Entity Identifier)", '[^A-Z0-9]', '', 'g')), 12) AS uei,

    -- Required DSBS fields (tuyos)
    NULLIF(d."Website",'')              AS dsbs_website,
    NULLIF(d."Phone number",'')         AS dsbs_owner_phone,
    NULLIF(d."Current principals",'')   AS dsbs_principals,
    NULLIF(d."CAGE code",'')            AS dsbs_cage,
    NULLIF(d."Year established",'')     AS year_established,
    NULLIF(d."Active SBA certifications",'') AS dsbs_certifications,

    -- NUEVO: campos de contacto pedidos por el cliente
    NULLIF(d."Contact person's name",'')  AS contact_person_name,
    NULLIF(d."Contact person's email",'') AS contact_person_email,

    -- Score para seleccionar la fila DSBS más completa por UEI
    (CASE WHEN COALESCE(NULLIF(d."Website",''),'')                 <> '' THEN 1 ELSE 0 END
   +  CASE WHEN COALESCE(NULLIF(d."Phone number",''),'')          <> '' THEN 1 ELSE 0 END
   +  CASE WHEN COALESCE(NULLIF(d."Current principals",''),'')    <> '' THEN 1 ELSE 0 END
   +  CASE WHEN COALESCE(NULLIF(d."Active SBA certifications",''),'') <> '' THEN 1 ELSE 0 END
   +  CASE WHEN COALESCE(NULLIF(d."CAGE code",''),'')             <> '' THEN 1 ELSE 0 END
   +  CASE WHEN COALESCE(NULLIF(d."Year established",''),'')      <> '' THEN 1 ELSE 0 END
   +  CASE WHEN COALESCE(NULLIF(d."Contact person's name",''),'') <> '' THEN 1 ELSE 0 END
   +  CASE WHEN COALESCE(NULLIF(d."Contact person's email",''),'')<> '' THEN 1 ELSE 0 END
    ) AS score
  FROM staging.dsbs_raw_full d
  WHERE d."UEI (Unique Entity Identifier)" IS NOT NULL
)
SELECT DISTINCT ON (uei)
  uei,
  dsbs_website,
  dsbs_owner_phone,
  dsbs_principals,
  dsbs_cage,
  year_established,
  dsbs_certifications,
  contact_person_name,
  contact_person_email
FROM base
ORDER BY uei, score DESC;


-- =========================
-- SAM CLEAN (Required fields, V2 layout)  [igual a tu versión]
-- =========================
DROP TABLE IF EXISTS staging.sam_clean CASCADE;
CREATE TABLE staging.sam_clean AS
WITH raw AS (SELECT string_to_array(line, '|') AS a FROM staging.sam_csv_line)
SELECT DISTINCT ON (UPPER(TRIM(a[1])))
  UPPER(TRIM(a[1])) AS uei,

  NULLIF(BTRIM(a[6]),'')       AS sam_registration_status,
  NULLIF(BTRIM(a[9]),'')::date AS sam_registration_expiration, -- ISO YYYY-MM-DD
  NULLIF(BTRIM(a[12]),'')      AS sam_legal_business_name,

  NULLIF(BTRIM(a[16]),'')      AS sam_address_line1,
  NULLIF(BTRIM(a[17]),'')      AS sam_address_line2,
  NULLIF(BTRIM(a[18]),'')      AS sam_address_city,
  NULLIF(BTRIM(a[19]),'')      AS sam_address_state,
  NULLIF(BTRIM(a[20]),'')      AS sam_address_zip,
  NULLIF(BTRIM(a[22]),'')      AS sam_address_country_code,

  NULLIF(concat_ws(', ',
      NULLIF(BTRIM(a[16]),''),
      NULLIF(BTRIM(a[17]),''),
      NULLIF(BTRIM(a[18]),''),
      NULLIF(BTRIM(a[19]),''),
      NULLIF(BTRIM(a[20]),''),
      NULLIF(BTRIM(a[22]),'')
  ),'') AS sam_structured_address,

  NULLIF(BTRIM(a[28]),'')      AS sam_entity_type,
  NULLIF(BTRIM(a[4]),'')       AS sam_cage
FROM raw
WHERE a[1] IS NOT NULL AND a[1] <> ''
ORDER BY 1;


-- ============================================
-- FINAL VIEW: CSV #2 (Phase 1 + Enrichment + Missing flags + Segments)
-- ============================================
DROP VIEW IF EXISTS core.v_final_enriched_segmented;
CREATE VIEW core.v_final_enriched_segmented AS
WITH enriched AS (
  SELECT
    m.*,

    -- DSBS
    d.dsbs_website,
    d.dsbs_owner_phone,            -- <- lo renombraremos en el export a phone_number
    d.dsbs_principals,
    d.dsbs_cage,
    d.year_established,
    d.dsbs_certifications,
    d.contact_person_name,
    d.contact_person_email,

    -- SAM
    s.sam_registration_status,
    s.sam_registration_expiration,
    s.sam_legal_business_name,
    s.sam_structured_address,      -- <- ya no cuenta como requerido en el flag
    s.sam_entity_type,
    s.sam_cage

  FROM core.base_metrics m
  LEFT JOIN staging.dsbs_clean d ON d.uei = m.uei
  LEFT JOIN staging.sam_clean  s ON s.uei = m.uei
),
seg AS (
  SELECT
    e.*,

    -- Segment C (igual)
    CASE WHEN
      (e.top_funding_agency_share >= 0.70 OR e.top_vehicle_share >= 0.80)
      AND (e.recompete_exposure_pct >= 0.35 OR e.expiring_obl_12m >= 2000000)
    THEN 'Y' ELSE 'N' END AS segment_c_raw,

    -- Segment B (igual)
    CASE WHEN
      e.unique_vehicles >= 1
      AND e.top_vehicle_share >= 0.65
      AND e.idv_related_share >= 0.25
      AND e.order_velocity <= 1.0
      AND e.total_awards >= 2
      AND e.top_funding_agency_share <= 0.90
    THEN 'Y' ELSE 'N' END AS segment_b_raw
  FROM enriched e
)
SELECT
  s.*,

  -- Exclusividad C sobre B
  CASE WHEN s.segment_c_raw = 'Y' THEN 'Y' ELSE 'N' END AS segment_c,
  CASE WHEN s.segment_c_raw = 'Y' THEN 'N' ELSE s.segment_b_raw END AS segment_b,

  -- FLAGS CORREGIDOS (bloques completos NULL)
  CASE WHEN
    COALESCE(s.dsbs_website,'') = ''
    AND COALESCE(s.dsbs_owner_phone,'') = ''
    AND COALESCE(s.dsbs_principals,'') = ''
    AND COALESCE(s.dsbs_cage,'') = ''
    AND COALESCE(s.year_established,'') = ''
    AND COALESCE(s.dsbs_certifications,'') = ''
    AND COALESCE(s.contact_person_name,'') = ''
    AND COALESCE(s.contact_person_email,'') = ''
  THEN 'Y' ELSE 'N' END AS enrichment_missing_dsbs,

  CASE WHEN
    COALESCE(s.sam_registration_status,'') = ''
    AND s.sam_registration_expiration IS NULL
    AND COALESCE(s.sam_legal_business_name,'') = ''
    AND COALESCE(s.sam_entity_type,'') = ''
    AND COALESCE(s.sam_cage,'') = ''
  THEN 'Y' ELSE 'N' END AS enrichment_missing_sam

FROM seg s;


-- =========================
-- PHASE 2 VALIDATION (must match Phase 1)
-- =========================
SELECT
  (SELECT COUNT(*) FROM core.base_metrics) AS phase1_rows,
  (SELECT COUNT(*) FROM core.v_final_enriched_segmented) AS phase2_rows,
  ((SELECT COUNT(*) FROM core.base_metrics) = (SELECT COUNT(*) FROM core.v_final_enriched_segmented)) AS row_count_match_pass;

SELECT
  COUNT(*) AS phase2_rows,
  COUNT(DISTINCT uei) AS phase2_distinct_uei,
  (COUNT(*) = COUNT(DISTINCT uei)) AS one_row_per_uei_pass
FROM core.v_final_enriched_segmented;

SELECT
  COUNT(*) AS rows_phase2,
  SUM(CASE WHEN enrichment_missing_dsbs='Y' THEN 1 ELSE 0 END) AS missing_dsbs_count,
  SUM(CASE WHEN enrichment_missing_sam='Y' THEN 1 ELSE 0 END) AS missing_sam_count
FROM core.v_final_enriched_segmented;





-- A) Same number of rows as Phase 1
SELECT 
  (SELECT COUNT(*) FROM core.base_metrics) AS phase1_rows,
  (SELECT COUNT(*) FROM core.v_final_enriched_segmented) AS phase2_rows,
  ((SELECT COUNT(*) FROM core.base_metrics) = (SELECT COUNT(*) FROM core.v_final_enriched_segmented)) AS row_count_match_pass;





-- B) 1 fila por UEI en Fase 2
SELECT
  COUNT(*) AS phase2_rows,
  COUNT(DISTINCT uei) AS phase2_distinct_uei,
  (COUNT(*) = COUNT(DISTINCT uei)) AS one_row_per_uei_pass
FROM core.v_final_enriched_segmented;




SELECT
  COUNT(*) AS total_ueis,
  SUM(CASE WHEN COALESCE(contact_person_name,'')  <> '' THEN 1 ELSE 0 END) AS ueis_con_nombre_contacto,
  SUM(CASE WHEN COALESCE(contact_person_email,'') <> '' THEN 1 ELSE 0 END) AS ueis_con_email_contacto
FROM core.v_final_enriched_segmented;


SELECT contact_person_name, contact_person_email
FROM core.v_final_enriched_segmented
ORDER BY random()
LIMIT 5;







-- 1) Same content Phase 1 vs Phase 2
SELECT
  (SELECT COUNT(*) FROM core.base_metrics)              AS phase1_rows,
  (SELECT COUNT(*) FROM core.v_final_enriched_segmented) AS phase2_rows,
  ((SELECT COUNT(*) FROM core.base_metrics) = (SELECT COUNT(*) FROM core.v_final_enriched_segmented)) AS row_count_match_pass;


-- 2) Uniqueness by UEI in Phase 2
SELECT
  COUNT(*) AS phase2_rows,
  COUNT(DISTINCT uei) AS phase2_distinct_uei,
  (COUNT(*) = COUNT(DISTINCT uei)) AS one_row_per_uei_pass
FROM core.v_final_enriched_segmented;

-- 3)  alias phone_number 
SELECT dsbs_owner_phone AS phone_number
FROM core.v_final_enriched_segmented
ORDER BY random()
LIMIT 5;

-- 4) Flags 
SELECT
  COUNT(*) AS rows_phase2,
  SUM(CASE WHEN enrichment_missing_dsbs='Y' THEN 1 ELSE 0 END) AS missing_dsbs_count,
  SUM(CASE WHEN enrichment_missing_sam='Y' THEN 1 ELSE 0 END) AS missing_sam_count
FROM core.v_final_enriched_segmented;
  



-- =========================
-- EXPORT CSV #2 (UTF-8, deterministic UEI ASC)
-- =========================
\copy (
  SELECT
    uei, company_name, total_obligation, total_awards, unique_vehicles,
    unique_funding_agencies, unique_awarding_offices, idv_related_share,
    top_vehicle_share, top_funding_agency_share, active_quarters,
    award_cadence_per_quarter, order_velocity, awards_per_1m,
    expiring_obl_12m, recompete_exposure_pct,

    -- DSBS 
    dsbs_website        AS website,
    dsbs_owner_phone    AS phone_number,
    dsbs_principals     AS principals,
    year_established    AS year_established,
    dsbs_certifications AS certifications,
    dsbs_cage           AS dsbs_cage,
    contact_person_name,
    contact_person_email,

    -- SAM
    sam_registration_status      AS registration_status,
    sam_registration_expiration  AS registration_expiration_date,
    sam_legal_business_name      AS legal_business_name,
    sam_structured_address       AS structured_address,
    sam_entity_type              AS entity_type,
    sam_cage                     AS sam_cage,

    -- Flags + segmentos
    enrichment_missing_dsbs,
    enrichment_missing_sam,
    segment_c,
    segment_b
  FROM core.v_final_enriched_segmented
  ORDER BY uei ASC
)
TO 'D:/proyectopg/deliveries-phase2/final_enriched_segmented_l24m.csv'
WITH (FORMAT CSV, HEADER, ENCODING 'UTF8');