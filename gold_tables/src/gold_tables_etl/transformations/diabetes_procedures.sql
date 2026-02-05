CREATE MATERIALIZED VIEW diabetes_procedures AS
SELECT
  pd.procedure_id
, pd.encounter_id
, pd.patient_id
, pd.procedure_start_dts
, pd.procedure_end_dts
, pd.procedure_code
, pd.procedure_description
FROM gold_procedures pd
JOIN diabetes_patients pat ON pd.patient_id = pat.patient_id