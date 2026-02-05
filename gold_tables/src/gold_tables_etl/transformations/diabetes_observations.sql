CREATE MATERIALIZED VIEW diabetes_observations AS
SELECT 
  o.patient_id
, o.observation_id
, o.encounter_id
, o.observation_dts
, o.observation_code
, o.observation_description
, o.observation_value
, o.observation_unit_of_measure
FROM gold_observations o
JOIN diabetes_patients pat ON o.patient_id = pat.patient_id
JOIN diabetes_encounters enc ON enc.encounter_id = o.encounter_id