CREATE MATERIALIZED VIEW gold_observations AS
SELECT 
  variant_get(id, '$', 'STRING') AS observation_id
, REPLACE(variant_get(subject, '$.reference', 'STRING'), 'urn:uuid:', '') AS patient_id
, REPLACE(variant_get(encounter, '$.reference', 'STRING'), 'urn:uuid:', '') AS encounter_id
, variant_get(effectiveDateTime, '$', 'TIMESTAMP') AS observation_dts
, variant_get(code, '$.coding[0].code', 'STRING') AS observation_code
, variant_get(code, '$.coding[0].display', 'STRING') AS observation_description
, variant_get(valueQuantity, '$.value', 'DOUBLE') AS observation_value
, variant_get(valueQuantity, '$.unit', 'STRING') AS observation_unit_of_measure
FROM silver_observation