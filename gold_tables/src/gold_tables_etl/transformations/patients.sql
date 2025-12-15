CREATE MATERIALIZED VIEW gold_patients AS
SELECT 
  patient_uuid
, variant_get(identifier, '$[0].value', 'STRING') AS patient_id
, variant_get(name, '$[0].family', 'STRING') AS last_name
, variant_get(name, '$[0].given[0]', 'STRING') AS first_name
, variant_get(identifier, '$[2].value', 'STRING') AS ssn
, variant_get(birthDate, '$', 'DATE') AS birth_date
, variant_get(gender, '$', 'STRING') AS gender
, variant_get(address, '$[0].line[0]', 'STRING') AS street_address
, variant_get(address, '$[0].city', 'STRING') AS city
, variant_get(address, '$[0].postalCode', 'STRING') AS zip_code
, variant_get(address, '$[0].state', 'STRING') AS state
FROM silver_patient