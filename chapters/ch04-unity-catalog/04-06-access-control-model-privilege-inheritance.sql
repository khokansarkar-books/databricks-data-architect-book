-- The Data Architect's Guide to Databricks | Chapter 4: Unity Catalog: Unified Governance, Security, and Discovery | Access control model and privilege inheritance | Listing 4.6

GRANT USE CATALOG ON CATALOG prod TO `data_engineers`;
GRANT USE SCHEMA ON SCHEMA prod.gold TO `data_engineers`;
GRANT SELECT ON TABLE prod.gold.orders TO `analysts`;
GRANT SELECT, MODIFY ON SCHEMA prod.silver TO `etl_service_principal`;
