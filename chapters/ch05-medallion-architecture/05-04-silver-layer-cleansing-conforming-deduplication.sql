-- The Data Architect's Guide to Databricks | Chapter 5: Medallion Architecture: Designing Bronze, Silver, and Gold | Silver layer: cleansing, conforming, and deduplication | Listing 5.4

-- Deduplicate by keeping the latest event per natural key
CREATE OR REPLACE TABLE silver.orders_dedup AS
SELECT * EXCEPT(rn)
FROM (
  SELECT *,
    ROW_NUMBER() OVER (
      PARTITION BY order_id
      ORDER BY event_ts DESC
    ) AS rn
  FROM bronze.orders_raw
)
WHERE rn = 1;
