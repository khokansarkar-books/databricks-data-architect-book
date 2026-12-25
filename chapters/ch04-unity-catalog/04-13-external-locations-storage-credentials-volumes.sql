-- The Data Architect's Guide to Databricks | Chapter 4: Unity Catalog: Unified Governance, Security, and Discovery | External locations, storage credentials, and volumes | Listing 4.13

CREATE TABLE prod.bronze.legacy_orders
USING DELTA
LOCATION 's3://my-company-landing/orders/';
