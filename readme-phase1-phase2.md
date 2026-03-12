Cohort Window: Last 24 months (L24M) based on MAX(action_date) from USAspending
Delivery: Two CSV files + this README
New in v2: Added contact_person_name and contact_person_email from DSBS 

1. Overview
This delivery includes two datasets derived from a two‑phase pipeline:
Phase 1 – Master Canonical L24M
File: master_canonical_l24m.csv
Contains canonical business metrics for all UEIs with eligible contract actions within the last 24 months.
Phase 2 – Final Enriched & Segmented Dataset
File: final_enriched_segmented_l24m.csv
Enriches the Phase 1 dataset with DSBS + SAM data, calculates enrichment‑completeness flags, and applies segmentation rules.
Both phases now include the two new DSBS contact fields requested:

contact_person_name
contact_person_email


2. Data Sources
USAspending L24M

Sole source for the analytical universe and all financial/cadence metrics.
Universe restricted to 9 target NAICS codes via additive filtering.
Metrics include: total obligations, award counts, unique vehicles, agency diversity, cadence, IDV shares, recompete exposure, etc.

SAM Public Extract (V2 DAT format)

Registration status
Expiration date (ISO YYYY-MM-DD)
Legal business name
Entity type
CAGE code
Structured address fields

DSBS – Small Business Search

Source of small business profile data:

website, phone, year established, CAGE, certifications, principals
NEW: DSBS contact name + email


DSBS provided as XLSX, converted to CSV UTF‑8 for ingestion.
Note: “Primary NAICS code” may contain multiple NAICS codes separated by commas.
This does not affect metrics, because NAICS filtering comes exclusively from USAspending.


3. Encoding & File Format

All output CSV files: UTF‑8, comma‑delimited
Quoted fields for cells containing commas or line breaks
Dates delivered in ISO format: YYYY-MM-DD
Optional Excel‑friendly text dates available upon request


4. Schema Summary
4.1 Phase 1 – master_canonical_l24m.csv
Includes:

Canonical L24M metrics:
total_obligation, total_awards, unique_vehicles,
unique_awarding_offices, unique_funding_agencies,
top_vehicle_share, top_funding_agency_share,
active_quarters, award_cadence_per_quarter,
order_velocity, awards_per_1m, expiring_obl_12m,
recompete_exposure_pct, idv_related_share
SAM fields:
sam_registration_status, sam_registration_expiration, sam_entity_type
DSBS fields:
dsbs_name, dsbs_cage, year_established, principals, certifications
NEW (v2):
contact_person_name, contact_person_email


4.2 Phase 2 – final_enriched_segmented_l24m.csv
Contains all Phase 1 fields plus:


DSBS enrichment:
dsbs_website, dsbs_owner_phone, dsbs_principals,
year_established, dsbs_certifications, dsbs_cage,
NEW: contact_person_name, contact_person_email


SAM enrichment:
registration_status, registration_expiration_date,
legal_business_name, structured_address, entity_type, sam_cage


Completeness flags:
enrichment_missing_dsbs
enrichment_missing_sam


Segmentation:
segment_b, segment_c
(Mutually exclusive: C overrides B when both conditions are met.)



5. Validation Summary
All validation checks passed:
Cardinality

Phase 1 row count = Phase 2 row count
Exactly 1 row per UEI in both phases

NAICS Additive Test

100% of rows fall within the 9 allowed NAICS codes
No rows outside of universe

Metric Integrity

No negative obligations
All share metrics ≤ 1
recompete_exposure_pct in [0,1]
No invalid denominators
expiring_obl_12m never exceeds total_obligation

Enrichment Coverage

DSBS completeness varies (≈25% fully complete, expected)
SAM completeness ≈95%
DSBS contact coverage ≈75%


6. Changes from Previous Version

Updated DSBS source (new XLSX → CSV UTF‑8)
Added two DSBS contact fields to both Phase 1 and Phase 2 outputs
No changes to:

L24M metric calculations
NAICS rules
Segmentation logic
Missing‑data definitions (kept stable)




7. Output Files

master_canonical_l24m.csv
final_enriched_segmented_l24m.csv
README_L24M_v2.md (this document)


8. Notes

If preferred, SAM expiration dates can be delivered as Excel‑friendly text (e.g., '2026/05/10).
DSBS NAICS fields are not used for universe filtering or metric calculations.
Additional DSBS fields can be exposed upon request.