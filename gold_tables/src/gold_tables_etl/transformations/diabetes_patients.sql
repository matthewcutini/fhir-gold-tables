CREATE MATERIALIZED VIEW diabetes_patients AS
SELECT DISTINCT
  p.patient_id
, p.last_name
, p.first_name
, p.gender
, p.birth_date
, c.onset_dts
, c.condition_description
FROM gold_patients p JOIN gold_conditions c WHERE p.patient_id = c.patient_id AND c.condition_description LIKE '%diabetes%'
