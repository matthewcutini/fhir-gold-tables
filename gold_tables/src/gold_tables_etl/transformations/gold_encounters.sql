CREATE MATERIALIZED VIEW gold_encounters AS
SELECT 
  encounter_uuid
, variant_get(identifier, '$[0].value', 'STRING') AS encounter_id
, REPLACE(variant_get(subject, '$.reference', 'STRING'), 'urn:uuid:', '') AS patient_id 
, variant_get(participant, '$[0].individual.display', 'STRING') AS provider_full_name
, variant_get(period, '$.start', 'TIMESTAMP') AS encounter_start_dts
, variant_get(period, '$.end', 'TIMESTAMP') AS encounter_end_dts
, variant_get(location, '$[0].location.display', 'STRING') AS location_name
, variant_get(type, '$[0].coding[0].code', 'STRING') AS encounter_type_code
, variant_get(type, '$[0].coding[0].display', 'STRING') AS encounter_type_description
FROM silver_encounter