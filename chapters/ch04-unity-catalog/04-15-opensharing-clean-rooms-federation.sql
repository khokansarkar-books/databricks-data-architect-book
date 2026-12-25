-- The Data Architect's Guide to Databricks | Chapter 4: Unity Catalog: Unified Governance, Security, and Discovery | OpenSharing, Clean Rooms and federation | Listing 4.15

CREATE SHARE quarterly_sales_share
COMMENT 'Curated sales data for partner reporting';

ALTER SHARE quarterly_sales_share
ADD TABLE prod.gold.regional_sales;

ALTER SHARE quarterly_sales_share
ADD TABLE prod.gold.product_catalog;
