CREATE MATERIALIZED VIEW gold_conditions AS
SELECT 
  variant_get(id, '$', 'STRING') AS condition_id
, REPLACE(variant_get(encounter, '$.reference', 'STRING'), 'urn:uuid:', '') AS encounter_id
, REPLACE(variant_get(subject, '$.reference', 'STRING'), 'urn:uuid:', '') AS patient_id
, variant_get(onsetDateTime, '$', 'TIMESTAMP') AS onset_dts
, variant_get(code, '$.coding[0].code', 'STRING') AS condition_code
, variant_get(code, '$.coding[0].display', 'STRING') AS condition_description
FROM silver_condition