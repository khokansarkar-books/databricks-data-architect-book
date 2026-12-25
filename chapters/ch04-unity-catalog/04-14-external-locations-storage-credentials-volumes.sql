-- The Data Architect's Guide to Databricks | Chapter 4: Unity Catalog: Unified Governance, Security, and Discovery | External locations, storage credentials, and volumes | Listing 4.14

-- Managed volume: files live in Unity Catalog's managed storage
CREATE VOLUME prod.bronze.landing_files;

-- External volume: files live at a path you specify, via an external location
CREATE EXTERNAL VOLUME prod.bronze.partner_dropzone
LOCATION 's3://my-company-landing/partner-files/';
