CREATE MATERIALIZED VIEW gold_procedures AS
SELECT 
  procedure_uuid
, variant_get(id, '$', 'STRING') AS procedure_id
, REPLACE(variant_get(encounter, '$.reference', 'STRING'), 'urn:uuid:', '') AS encounter_id
, REPLACE(variant_get(subject, '$.reference', 'STRING'), 'urn:uuid:', '') AS patient_id 
, variant_get(performedPeriod, '$.start', 'TIMESTAMP') AS procedure_start_dts
, variant_get(performedPeriod, '$.end', 'TIMESTAMP') AS procedure_end_dts
, variant_get(code, '$.coding[0].code', 'STRING') AS procedure_code
, variant_get(code, '$.text', 'STRING') AS procedure_description
FROM silver_procedure