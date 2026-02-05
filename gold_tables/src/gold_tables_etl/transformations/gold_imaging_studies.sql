CREATE MATERIALIZED VIEW gold_imaging_studies AS
SELECT 
  imagingstudy_uuid AS imaging_study_uuid
, variant_get(id, '$', 'STRING') AS imaging_study_id
, REPLACE(variant_get(subject, '$.reference', 'STRING'), 'urn:uuid:', '') AS patient_id 
, variant_get(series, '$[0].bodySite.code', 'STRING') AS body_site_code
, variant_get(series, '$[0].bodySite.display', 'STRING') AS body_site_description
, variant_get(series, '$[0].instance[0].title', 'STRING') AS body_site_title
, variant_get(series, '$[0].modality.display', 'STRING') AS imaging_type_description
, variant_get(series, '$[0].started', 'STRING') AS imaging_study_dts
, REPLACE(variant_get(encounter, '$.reference', 'STRING'), 'urn:uuid:', '') AS encounter_id
, variant_get(procedureCode, '$[0].coding[0].code', 'STRING') AS procedure_code
, variant_get(location, '$.display', 'STRING') AS location_description
FROM silver_imagingstudy