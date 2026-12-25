-- The Data Architect's Guide to Databricks | Chapter 4: Unity Catalog: Unified Governance, Security, and Discovery | External locations, storage credentials, and volumes | Listing 4.12

CREATE EXTERNAL LOCATION landing_zone
URL 's3://my-company-landing/orders/'
WITH (STORAGE CREDENTIAL uc_data_access_role);

GRANT READ FILES ON EXTERNAL LOCATION landing_zone TO `data_engineers`;
