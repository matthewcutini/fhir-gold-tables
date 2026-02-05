CREATE MATERIALIZED VIEW diabetes_claims_totals AS
SELECT 
  p.patient_id
, CAST(SUM(c.claim_total_amount) AS DECIMAL(10,2)) AS total_claim_amount
FROM diabetes_patients p JOIN gold_claims c WHERE p.patient_id = c.patient_id
GROUP BY p.patient_id