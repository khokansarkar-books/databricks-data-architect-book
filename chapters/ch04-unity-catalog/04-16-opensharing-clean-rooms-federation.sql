-- The Data Architect's Guide to Databricks | Chapter 4: Unity Catalog: Unified Governance, Security, and Discovery | OpenSharing, Clean Rooms and federation | Listing 4.16

CREATE RECIPIENT acme_corp_partner;

GRANT SELECT ON SHARE quarterly_sales_share TO RECIPIENT acme_corp_partner;
