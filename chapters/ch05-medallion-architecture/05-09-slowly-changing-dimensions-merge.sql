-- The Data Architect's Guide to Databricks | Chapter 5: Medallion Architecture: Designing Bronze, Silver, and Gold | Slowly changing dimensions with MERGE | Listing 5.9

CREATE OR REFRESH STREAMING TABLE silver.customers_scd2;

CREATE FLOW customers_scd2_flow
AS AUTO CDC INTO silver.customers_scd2
FROM STREAM(bronze.customer_changes)
KEYS (customer_id)
SEQUENCE BY change_ts
STORED AS SCD TYPE 2;
