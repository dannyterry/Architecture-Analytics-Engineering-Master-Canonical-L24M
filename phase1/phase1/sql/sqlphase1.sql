/* ==============================================================================
   MASTER CANONICAL L24M - FINAL COMPLIANT PIPELINE (FULL SCHEMA)
   PROJECT: USAspending + SAM + DSBS  ACtualizado
   COMPLIANCE: Positive-only obligations | Bounded concentration | Cadence locked |
              NAICS 9 additive | Deterministic UEI ASC | Validation outputs
   =========================================================================== */

\set ON_ERROR_STOP on
BEGIN;

-- 1) SCHEMAS -----------------------------------------------------------------
CREATE SCHEMA IF NOT EXISTS staging;
CREATE SCHEMA IF NOT EXISTS core;

-- 2) STAGING TABLES ----------------------------------------------------------
DROP TABLE IF EXISTS staging.usaspending_raw_full CASCADE;
CREATE TABLE staging.usaspending_raw_full (
    contract_transaction_unique_key text, contract_award_unique_key text, award_id_piid text,
    modification_number text, transaction_number text, parent_award_agency_id text,
    parent_award_agency_name text, parent_award_id_piid text, parent_award_modification_number text,
    federal_action_obligation text, total_dollars_obligated text, total_outlayed_amount_for_overall_award text,
    base_and_exercised_options_value text, current_total_value_of_award text, base_and_all_options_value text,
    potential_total_value_of_award text, disaster_emergency_fund_codes_for_overall_award text,
    outlayed_amount_from_COVID_19_supplementals_for_overall_award text, obligated_amount_from_COVID_19_supplementals_for_overall_award text,
    outlayed_amount_from_IIJA_supplemental_for_overall_award text, obligated_amount_from_IIJA_supplemental_for_overall_award text,
    action_date text, action_date_fiscal_year text, period_of_performance_start_date text,
    period_of_performance_current_end_date text, period_of_performance_potential_end_date text,
    ordering_period_end_date text, solicitation_date text, awarding_agency_code text,
    awarding_agency_name text, awarding_sub_agency_code text, awarding_sub_agency_name text,
    awarding_office_code text, awarding_office_name text, funding_agency_code text,
    funding_agency_name text, funding_sub_agency_code text, funding_sub_agency_name text,
    funding_office_code text, funding_office_name text, treasury_accounts_funding_this_award text,
    federal_accounts_funding_this_award text, object_classes_funding_this_award text,
    program_activities_funding_this_award text, foreign_funding text, foreign_funding_description text,
    sam_exception text, sam_exception_description text, recipient_uei text, recipient_duns text,
    recipient_name text, recipient_name_raw text, recipient_doing_business_as_name text, cage_code text,
    recipient_parent_uei text, recipient_parent_duns text, recipient_parent_name text, recipient_parent_name_raw text,
    recipient_country_code text, recipient_country_name text, recipient_address_line_1 text, recipient_address_line_2 text,
    recipient_city_name text, prime_award_transaction_recipient_county_fips_code text, recipient_county_name text,
    prime_award_transaction_recipient_state_fips_code text, recipient_state_code text, recipient_state_name text,
    recipient_zip_4_code text, prime_award_transaction_recipient_cd_original text, prime_award_transaction_recipient_cd_current text,
    recipient_phone_number text, recipient_fax_number text, primary_place_of_performance_country_code text,
    primary_place_of_performance_country_name text, primary_place_of_performance_city_name text,
    prime_award_transaction_place_of_performance_county_fips_code text, primary_place_of_performance_county_name text,
    prime_award_transaction_place_of_performance_state_fips_code text, primary_place_of_performance_state_code text,
    primary_place_of_performance_state_name text, primary_place_of_performance_zip_4 text,
    prime_award_transaction_place_of_performance_cd_original text, prime_award_transaction_place_of_performance_cd_current text,
    award_or_idv_flag text, award_type_code text, award_type text, idv_type_code text, idv_type text,
    multiple_or_single_award_idv_code text, multiple_or_single_award_idv text, type_of_idc_code text,
    type_of_idc text, type_of_contract_pricing_code text, type_of_contract_pricing text, transaction_description text,
    prime_award_base_transaction_description text, action_type_code text, action_type text, solicitation_identifier text,
    number_of_actions text, inherently_governmental_functions text, inherently_governmental_functions_description text,
    product_or_service_code text, product_or_service_code_description text, contract_bundling_code text,
    contract_bundling text, dod_claimant_program_code text, dod_claimant_program_description text,
    naics_code text, naics_description text, recovered_materials_sustainability_code text,
    recovered_materials_sustainability text, domestic_or_foreign_entity_code text, domestic_or_foreign_entity text,
    dod_acquisition_program_code text, dod_acquisition_program_description text,
    information_technology_commercial_item_category_code text, information_technology_commercial_item_category text,
    epa_designated_product_code text, epa_designated_product text, country_of_product_or_service_origin_code text,
    country_of_product_or_service_origin text, place_of_manufacture_code text, place_of_manufacture text,
    subcontracting_plan_code text, subcontracting_plan text, extent_competed_code text, extent_competed text,
    solicitation_procedures_code text, solicitation_procedures text, type_of_set_aside_code text,
    type_of_set_aside text, evaluated_preference_code text, evaluated_preference text, research_code text,
    research text, fair_opportunity_limited_sources_code text, fair_opportunity_limited_sources text,
    other_than_full_and_open_competition_code text, other_than_full_and_open_competition text,
    number_of_offers_received text, commercial_item_acquisition_procedures_code text,
    commercial_item_acquisition_procedures text, small_business_competitiveness_demonstration_program text,
    simplified_procedures_for_certain_commercial_items_code text, simplified_procedures_for_certain_commercial_items text,
    a76_fair_act_action_code text, a76_fair_act_action text, fed_biz_opps_code text, fed_biz_opps text,
    local_area_set_aside_code text, local_area_set_aside text, price_evaluation_adjustment_preference_percent_difference text,
    clinger_cohen_act_planning_code text, clinger_cohen_act_planning text, materials_supplies_articles_equipment_code text,
    materials_supplies_articles_equipment text, labor_standards_code text, labor_standards text,
    construction_wage_rate_requirements_code text, construction_wage_rate_requirements text,
    interagency_contracting_authority_code text, interagency_contracting_authority text, other_statutory_authority text,
    program_acronym text, parent_award_type_code text, parent_award_type text, parent_award_single_or_multiple_code text,
    parent_award_single_or_multiple text, major_program text, national_interest_action_code text,
    national_interest_action text, cost_or_pricing_data_code text, cost_or_pricing_data text,
    cost_accounting_standards_clause_code text, cost_accounting_standards_clause text,
    government_furnished_property_code text, government_furnished_property text, sea_transportation_code text,
    sea_transportation text, undefinitized_action_code text, undefinitized_action text, consolidated_contract_code text,
    consolidated_contract text, performance_based_service_acquisition_code text,
    performance_based_service_acquisition text, multi_year_contract_code text, multi_year_contract text,
    contract_financing_code text, contract_financing text, purchase_card_as_payment_method_code text,
    purchase_card_as_payment_method text, contingency_humanitarian_or_peacekeeping_operation_code text,
    contingency_humanitarian_or_peacekeeping_operation text, alaskan_native_corporation_owned_firm text,
    american_indian_owned_business text, indian_tribe_federally_recognized text, native_hawaiian_organization_owned_firm text,
    tribally_owned_firm text, veteran_owned_business text, service_disabled_veteran_owned_business text,
    woman_owned_business text, women_owned_small_business text, economically_disadvantaged_women_owned_small_business text,
    joint_venture_women_owned_small_business text, joint_venture_economic_disadvantaged_women_owned_small_bus text,
    minority_owned_business text, subcontinent_asian_asian_indian_american_owned_business text,
    asian_pacific_american_owned_business text, black_american_owned_business text, hispanic_american_owned_business text,
    native_american_owned_business text, other_minority_owned_business text,
    contracting_officers_determination_of_business_size text, contracting_officers_determination_of_business_size_code text,
    emerging_small_business text, community_developed_corporation_owned_firm text, labor_surplus_area_firm text,
    us_federal_government text, federally_funded_research_and_development_corp text, federal_agency text,
    us_state_government text, us_local_government text, city_local_government text, county_local_government text,
    inter_municipal_local_government text, local_government_owned text, municipality_local_government text,
    school_district_local_government text, township_local_government text, us_tribal_government text,
    foreign_government text, organizational_type text, corporate_entity_not_tax_exempt text,
    corporate_entity_tax_exempt text, partnership_or_limited_liability_partnership text, sole_proprietorship text,
    small_agricultural_cooperative text, international_organization text, us_government_entity text,
    community_development_corporation text, domestic_shelter text, educational_institution text, foundation text,
    hospital_flag text, manufacturer_of_goods text, veterinary_hospital text, hispanic_servicing_institution text,
    receives_contracts text, receives_financial_assistance text, receives_contracts_and_financial_assistance text,
    airport_authority text, council_of_governments text, housing_authorities_public_tribal text, interstate_entity text,
    planning_commission text, port_authority text, transit_authority text, subchapter_scorporation text,
    limited_liability_corporation text, foreign_owned text, for_profit_organization text, nonprofit_organization text,
    other_not_for_profit_organization text, the_ability_one_program text, private_university_or_college text,
    state_controlled_institution_of_higher_learning text, "1862_land_grant_college" text,
    "1890_land_grant_college" text, "1994_land_grant_college" text, minority_institution text,
    historically_black_college text, tribal_college text, alaskan_native_servicing_institution text,
    native_hawaiian_servicing_institution text, school_of_forestry text, veterinary_college text,
    dot_certified_disadvantage text, self_certified_small_disadvantaged_business text,
    small_disadvantaged_business text, c8a_program_participant text, historically_underutilized_business_zone_hubzone_firm text,
    sba_certified_8a_joint_venture text, highly_compensated_officer_1_name text, highly_compensated_officer_1_amount text,
    highly_compensated_officer_2_name text, highly_compensated_officer_2_amount text,
    highly_compensated_officer_3_name text, highly_compensated_officer_3_amount text,
    highly_compensated_officer_4_name text, highly_compensated_officer_4_amount text,
    highly_compensated_officer_5_name text, highly_compensated_officer_5_amount text,
    usaspending_permalink text, initial_report_date text, last_modified_date text
);

DROP TABLE IF EXISTS staging.dsbs_raw_full CASCADE;

CREATE TABLE staging.dsbs_raw_full (
  "Business name" text,
  "Capabilities narrative" text,
  "Capabilities statement link" text,
  "Active SBA certifications" text,
  "Contact person's name" text,
  "Contact person's email" text,
  "Address line 1" text,
  "Address line 2" text,
  "City" text,
  "State" text,
  "Zipcode" text,
  "Primary NAICS code" text,
  "UEI (Unique Entity Identifier)" text,
  "Phone number" text,
  "Website" text,
  "CAGE code" text,
  "Year established" text,
  "Current principals" text,
  "Business type and self-certifications" text,  -- NUEVA
  "8(a) exit date" text,
  "Veteran-Owned Small Business (VOSB) certification status" text,
  "All NAICS codes" text                          -- NUEVA (al final)
);

DROP TABLE IF EXISTS staging.sam_csv_line CASCADE;
CREATE TABLE staging.sam_csv_line ( line text );

-- 3) LOAD --------------------------------------------------------------------
\copy staging.usaspending_raw_full FROM 'D:/proyectopg/input/USAspending.csv'
  WITH (FORMAT CSV, HEADER, ENCODING 'UTF8');
\copy staging.dsbs_raw_full FROM 'D:/proyectopg/input/SBS export 2.28.2026 (all 9 NAICS codes) 145k Companies.csv' WITH (FORMAT CSV, HEADER, ENCODING 'UTF8', QUOTE '"')
\copy staging.sam_csv_line FROM 'D:/proyectopg/input/SAM_PUBLIC_UTF-8_MONTHLY_V2_20260201.dat'
  WITH (FORMAT csv, DELIMITER E'\x01', QUOTE E'\b', ESCAPE E'\b', ENCODING 'LATIN1');

-- 4) CORE WORK TABLE (AWARD-only, L24M, NAICS additive 9-code, positive-only) --
DROP TABLE IF EXISTS core.usaspending_l24m_work CASCADE;
CREATE TABLE core.usaspending_l24m_work AS
WITH anchor AS (
  SELECT MAX(action_date::date) AS run_date
  FROM staging.usaspending_raw_full
)
SELECT
  UPPER(TRIM(f.recipient_uei)) AS uei,
  f.recipient_name,
  f.award_id_piid,
  f.funding_agency_name,
  NULLIF(f.awarding_office_code,'') AS awarding_office_code,
  COALESCE(NULLIF(f.parent_award_id_piid,''), f.award_id_piid) AS vehicle_id,
  GREATEST(f.federal_action_obligation::numeric, 0) AS pos_obligation,
  f.naics_code,
  f.action_date::date AS action_dt,
  NULLIF(f.period_of_performance_current_end_date,'')::date AS pop_end_date,
  EXTRACT(YEAR FROM f.action_date::date + INTERVAL '3 months') || '-Q' ||
  EXTRACT(QUARTER FROM f.action_date::date + INTERVAL '3 months') AS fiscal_q
FROM staging.usaspending_raw_full f
CROSS JOIN anchor a
WHERE f.award_or_idv_flag = 'AWARD'
  AND f.action_date::date BETWEEN (a.run_date - INTERVAL '24 months') AND a.run_date
  AND f.naics_code IN ('541512','541519','541330','541611','541690','541511','541513','541612','541618');

-- 5) BASE METRICS (includes NEW canonical fields, cadence locked, bounded shares) --
DROP TABLE IF EXISTS core.base_metrics CASCADE;
CREATE TABLE core.base_metrics AS
WITH agency_share AS (
  SELECT uei, funding_agency_name, SUM(pos_obligation) AS ag_sum,
         ROW_NUMBER() OVER (PARTITION BY uei ORDER BY SUM(pos_obligation) DESC) AS rk
  FROM core.usaspending_l24m_work
  GROUP BY 1,2
),
vehicle_share AS (
  SELECT uei, vehicle_id, SUM(pos_obligation) AS veh_sum,
         ROW_NUMBER() OVER (PARTITION BY uei ORDER BY SUM(pos_obligation) DESC) AS rk
  FROM core.usaspending_l24m_work
  GROUP BY 1,2
),
agg AS (
  SELECT
    w.uei,
    MIN(w.recipient_name) AS company_name,

    -- Locked: positive-only aggregation
    COALESCE(SUM(w.pos_obligation),0)::numeric(24,6) AS total_obligation,

    COALESCE(COUNT(DISTINCT w.award_id_piid),0) AS total_awards,
    COALESCE(COUNT(DISTINCT w.vehicle_id),0) AS unique_vehicles,

    COALESCE(COUNT(DISTINCT w.funding_agency_name),0) AS unique_funding_agencies,
    COALESCE(COUNT(DISTINCT w.awarding_office_code),0) AS unique_awarding_offices,

    -- Locked: quarters with obligation > 0 only
    COALESCE(COUNT(DISTINCT CASE WHEN w.pos_obligation > 0 THEN w.fiscal_q END),0) AS active_quarters
  FROM core.usaspending_l24m_work w
  GROUP BY 1
),
expiring AS (
  SELECT
    w.uei,
    -- Locked (time-based only, no competition flags):
    -- expiring_obl_12m = SUM(GREATEST(obligation,0)) where POP_end_date <= CURRENT_DATE + 12 months
    COALESCE(SUM(
      CASE
        WHEN w.pop_end_date IS NOT NULL
         AND w.pop_end_date <= (CURRENT_DATE + INTERVAL '12 months')
        THEN w.pos_obligation ELSE 0
      END
    ),0)::numeric(24,6) AS expiring_obl_12m
  FROM core.usaspending_l24m_work w
  GROUP BY 1
)
SELECT
  a.uei,
  a.company_name,
  a.total_obligation,
  a.total_awards,
  a.unique_vehicles,

  a.unique_funding_agencies,
  a.unique_awarding_offices,

  -- idv_related_share (within AWARD universe; vehicle_id differs from award_id_piid)
  COALESCE((
    SELECT SUM(w.pos_obligation)
    FROM core.usaspending_l24m_work w
    WHERE w.uei = a.uei AND w.award_id_piid <> w.vehicle_id
  ) / NULLIF(a.total_obligation,0), 0)::numeric(24,6) AS idv_related_share,

  -- top shares (bounded by construction)
  COALESCE(
    (SELECT MAX(v.veh_sum) FROM vehicle_share v WHERE v.uei = a.uei AND v.rk = 1)
    / NULLIF(a.total_obligation,0), 0
  )::numeric(24,6) AS top_vehicle_share,

  COALESCE(
    (SELECT MAX(ag.ag_sum) FROM agency_share ag WHERE ag.uei = a.uei AND ag.rk = 1)
    / NULLIF(a.total_obligation,0), 0
  )::numeric(24,6) AS top_funding_agency_share,

  a.active_quarters,

  -- Locked: award_cadence_per_quarter = total_awards / active_quarters
  COALESCE(a.total_awards::numeric / NULLIF(a.active_quarters,0), 0)::numeric(24,6) AS award_cadence_per_quarter,

  -- order_velocity (kept aligned with prior canonical usage; required field)
  COALESCE(a.total_awards::numeric / NULLIF(a.active_quarters,0), 0)::numeric(24,6) AS order_velocity,

  -- awards per $1M
  COALESCE(a.total_awards::numeric / NULLIF(a.total_obligation/1000000,0), 0)::numeric(24,6) AS awards_per_1m,

  e.expiring_obl_12m,

  -- Locked: recompete_exposure_pct = expiring_obl_12m / total_obligation (time-based only)
  COALESCE(e.expiring_obl_12m / NULLIF(a.total_obligation,0), 0)::numeric(24,6) AS recompete_exposure_pct
FROM agg a
LEFT JOIN expiring e ON e.uei = a.uei;

-- 6) ENRICHMENT: DSBS (dedupe) ------------------------------------------------
DROP TABLE IF EXISTS staging.dsbs_clean CASCADE;
CREATE TABLE staging.dsbs_clean AS
WITH base AS (
  SELECT
    LEFT(UPPER(regexp_replace(d."UEI (Unique Entity Identifier)", '[^A-Z0-9]', '', 'g')), 12) AS uei,
    d."Business name"                         AS dsbs_business_name,
    NULLIF(d."CAGE code",'')                  AS dsbs_cage,
    NULLIF(d."Year established",'')           AS year_established,
    NULLIF(d."Current principals",'')         AS principals,
    NULLIF(d."Active SBA certifications",'')  AS certifications,

    /* NUEVO: campos de contacto requeridos por el cliente */
    NULLIF(d."Contact person's name",'')      AS contact_person_name,
    NULLIF(d."Contact person's email",'')     AS contact_person_email,

    /* score para quedarnos con la fila DSBS más completa por UEI */
    (CASE WHEN d."Current principals"           IS NOT NULL THEN 1 ELSE 0 END
   +  CASE WHEN d."Active SBA certifications"   IS NOT NULL THEN 1 ELSE 0 END
   +  CASE WHEN d."CAGE code"                   IS NOT NULL THEN 1 ELSE 0 END
   +  CASE WHEN d."Year established"            IS NOT NULL THEN 1 ELSE 0 END
   +  CASE WHEN d."Contact person's name"       IS NOT NULL THEN 1 ELSE 0 END
   +  CASE WHEN d."Contact person's email"      IS NOT NULL THEN 1 ELSE 0 END
    ) AS score
  FROM staging.dsbs_raw_full d
  WHERE d."UEI (Unique Entity Identifier)" IS NOT NULL
)
SELECT DISTINCT ON (uei)
  uei, dsbs_business_name, dsbs_cage, year_established, principals, certifications,
  contact_person_name, contact_person_email
FROM base
ORDER BY uei, score DESC;


-- 7) ENRICHMENT: SAM (ISO date) ----------------------------------------------
DROP TABLE IF EXISTS staging.sam_clean CASCADE;
CREATE TABLE staging.sam_clean AS
WITH raw AS ( SELECT string_to_array(line, '|') AS a FROM staging.sam_csv_line )
SELECT DISTINCT ON (UPPER(TRIM(a[1])))
  UPPER(TRIM(a[1])) AS uei,
  NULLIF(BTRIM(a[6]),'') AS sam_registration_status,
  NULLIF(BTRIM(a[9]),'')::date AS sam_registration_expiration, -- ISO YYYY-MM-DD
  NULLIF(BTRIM(a[7]),'') AS sam_entity_type,
  NULLIF(BTRIM(a[12]),'') AS dsbs_name,
  NULLIF(BTRIM(a[49]),'') AS dsbs_cage
FROM raw
WHERE a[1] IS NOT NULL AND a[1] <> ''
ORDER BY 1;

-- 8) MASTER CANONICAL VIEW ----------------------------------------------------
DROP VIEW IF EXISTS core.v_master_canonical;
CREATE VIEW core.v_master_canonical AS
SELECT
  m.*,
  s.sam_registration_status,
  s.sam_registration_expiration,
  s.sam_entity_type,
  s.dsbs_name,
  s.dsbs_cage,
  d.year_established,
  d.principals,
  d.certifications,

  /* NUEVO: contactos DSBS */
  d.contact_person_name,
  d.contact_person_email

FROM core.base_metrics m
LEFT JOIN staging.sam_clean  s ON s.uei = m.uei
LEFT JOIN staging.dsbs_clean d ON d.uei = m.uei;


-- 9) VALIDATION OUTPUTS (client protocol) ------------------------------------
WITH final AS (SELECT * FROM core.v_master_canonical)
SELECT
  COUNT(*) AS row_count,
  COUNT(DISTINCT uei) AS distinct_uei,
  (COUNT(*) = COUNT(DISTINCT uei)) AS uei_uniqueness_pass,

  MIN(total_obligation) AS min_total_obligation,
  (MIN(total_obligation) >= 0) AS min_obligation_pass,

  MAX(top_vehicle_share) AS max_top_vehicle_share,
  (MAX(top_vehicle_share) <= 1.0) AS vehicle_share_pass,

  MAX(top_funding_agency_share) AS max_top_funding_agency_share,
  (MAX(top_funding_agency_share) <= 1.0) AS agency_share_pass,

  EXISTS(SELECT 1 FROM final WHERE idv_related_share > 0) AS idv_share_exists
FROM final;

-- Required columns present check (will fail if any missing) -------------------
-- Required columns present check (ampliado con contactos)
SELECT
  unique_awarding_offices,
  unique_funding_agencies,
  top_vehicle_share,
  top_funding_agency_share,
  active_quarters,
  award_cadence_per_quarter,
  order_velocity,
  awards_per_1m,
  expiring_obl_12m,
  recompete_exposure_pct,
  total_obligation,
  idv_related_share,
  sam_registration_status,
  sam_registration_expiration,
  sam_entity_type,
  dsbs_name,
  dsbs_cage,
  year_established,
  principals,
  certifications,

  /* NUEVO requerimiento */
  contact_person_name,
  contact_person_email
FROM core.v_master_canonical
LIMIT 1;

-- NAICS additive confirmation -------------------------------------------------
SELECT
  SUM(CASE WHEN naics_code IN ('541512','541519','541330','541611','541690','541511','541513','541612','541618')
           THEN 1 ELSE 0 END) AS in_universe_rows,
  SUM(CASE WHEN naics_code NOT IN ('541512','541519','541330','541611','541690','541511','541513','541612','541618')
           THEN 1 ELSE 0 END) AS out_universe_rows
FROM core.usaspending_l24m_work;

-- Spot-check 3 random UEIs ----------------------------------------------------
SELECT *
FROM core.v_master_canonical
ORDER BY random()
LIMIT 3;



SELECT
  MIN(recompete_exposure_pct) AS min_recompete_exposure_pct,
  MAX(recompete_exposure_pct) AS max_recompete_exposure_pct,
  (MIN(recompete_exposure_pct) >= 0) AS recompete_min_pass,
  (MAX(recompete_exposure_pct) <= 1) AS recompete_max_pass
FROM core.v_master_canonical;


SELECT
  MAX(expiring_obl_12m - total_obligation) AS max_expiring_minus_total,
  SUM(CASE WHEN expiring_obl_12m > total_obligation THEN 1 ELSE 0 END) AS rows_expiring_gt_total
FROM core.v_master_canonical;


SELECT
  SUM(CASE WHEN active_quarters = 0 AND award_cadence_per_quarter <> 0 THEN 1 ELSE 0 END) AS bad_zero_div,
  SUM(CASE WHEN active_quarters > 0
            AND ABS(award_cadence_per_quarter - (total_awards::numeric / active_quarters)) > 1e-6
           THEN 1 ELSE 0 END) AS bad_denominator
FROM core.v_master_canonical;


SELECT
  SUM(CASE WHEN total_obligation IS NULL THEN 1 ELSE 0 END) AS null_total_obligation,
  SUM(CASE WHEN top_vehicle_share IS NULL THEN 1 ELSE 0 END) AS null_top_vehicle_share,
  SUM(CASE WHEN top_funding_agency_share IS NULL THEN 1 ELSE 0 END) AS null_top_funding_agency_share,
  SUM(CASE WHEN recompete_exposure_pct IS NULL THEN 1 ELSE 0 END) AS null_recompete_exposure_pct
FROM core.v_master_canonical;





SELECT
  COUNT(*) AS total_ueis,
  SUM(CASE WHEN COALESCE(contact_person_name,'') <> ''  THEN 1 ELSE 0 END) AS ueis_con_nombre_contacto,
  SUM(CASE WHEN COALESCE(contact_person_email,'') <> '' THEN 1 ELSE 0 END) AS ueis_con_email_contacto
FROM core.v_master_canonical;




SELECT uei, company_name, total_awards, active_quarters, award_cadence_per_quarter
FROM core.v_master_canonical
WHERE active_quarters = 0 AND award_cadence_per_quarter <> 0;


SELECT contact_person_name, contact_person_email
FROM core.v_master_canonical
ORDER BY random()
LIMIT 5;

-- 10) MASTER CANONICAL EXPORT (FULL) -----------------------------------------
\copy (
  SELECT
    uei,
    company_name,
    total_obligation,
    total_awards,
    unique_vehicles,
    unique_awarding_offices,
    unique_funding_agencies,
    top_vehicle_share,
    top_funding_agency_share,
    active_quarters,
    award_cadence_per_quarter,
    order_velocity,
    awards_per_1m,
    expiring_obl_12m,
    recompete_exposure_pct,
    idv_related_share,

    sam_registration_status,
    sam_registration_expiration,
    sam_entity_type,
    dsbs_name,
    dsbs_cage,
    year_established,
    principals,
    certifications,

    /* NUEVO: requerido por cliente */
    contact_person_name,
    contact_person_email

  FROM core.v_master_canonical
  ORDER BY uei ASC
) TO 'D:/proyectopg/output/master_canonical_l24m.csv'
WITH (FORMAT CSV, HEADER, ENCODING 'UTF8');



/* 
Export note:
The date column is formatted as YYYY/MM/DD and forced as text using a
leading single quote. This prevents Excel from automatically changing
the date format when opening the CSV.

\copy (SELECT uei, company_name, total_obligation, total_awards, unique_vehicles, 
unique_awarding_offices, unique_funding_agencies, top_vehicle_share, top_funding_agency_share, 
active_quarters, award_cadence_per_quarter, order_velocity, awards_per_1m, expiring_obl_12m, recompete_exposure_pct,
idv_related_share, sam_registration_status, '''' || to_char(sam_registration_expiration::date, 'YYYY/MM/DD') 
AS sam_registration_expiration, sam_entity_type, dsbs_name, dsbs_cage, year_established, principals, certifications 
FROM core.v_master_canonical ORDER BY uei ASC) TO 'D:/proyectopg/deliveries/master_canonical_l24m.csv' WITH (FORMAT CSV, HEADER, ENCODING 'UTF8')
*/


