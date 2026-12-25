-- The Data Architect's Guide to Databricks | Chapter 4: Unity Catalog: Unified Governance, Security, and Discovery | Three-level namespace: catalog.schema.table | Listing 4.5

USE CATALOG prod;
USE SCHEMA gold;

SELECT * FROM orders;   -- resolves to prod.gold.orders
