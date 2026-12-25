-- The Data Architect's Guide to Databricks | Chapter 4: Unity Catalog: Unified Governance, Security, and Discovery | Three-level namespace: catalog.schema.table | Listing 4.3

SELECT customer_id, order_total
FROM prod.gold.orders
WHERE order_date >= '2026-01-01';
