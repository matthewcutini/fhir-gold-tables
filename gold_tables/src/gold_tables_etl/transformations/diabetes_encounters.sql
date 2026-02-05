CREATE MATERIALIZED VIEW diabetes_encounters AS
SELECT DISTINCT
  p.patient_id
, e.encounter_id
, e.encounter_start_dts
, e.location_name
, e.encounter_type_code
, e.encounter_type_description
FROM diabetes_patients p JOIN gold_encounters e WHERE p.patient_id = e.patient_id