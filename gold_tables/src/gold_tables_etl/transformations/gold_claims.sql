CREATE MATERIALIZED VIEW gold_claims AS
SELECT
  claim_uuid
, variant_get(id, '$', 'STRING') AS claim_id
, variant_get(created, '$', 'TIMESTAMP') AS claim_created_dts
, REPLACE(variant_get(patient, '$.reference', 'STRING'), 'urn:uuid:', '') AS patient_id 
, variant_get(provider, '$.display', 'STRING') AS location_name
, variant_get(item, '$[0].productOrService.text', 'STRING') AS procedure_description
, variant_get(total, '$.value', 'DOUBLE') AS claim_total_amount
FROM silver_claim