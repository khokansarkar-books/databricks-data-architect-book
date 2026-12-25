-- The Data Architect's Guide to Databricks | Chapter 5: Medallion Architecture: Designing Bronze, Silver, and Gold | Slowly changing dimensions with MERGE | Listing 5.7

CREATE OR REPLACE TEMPORARY VIEW staged_updates AS
SELECT
  customer_id,
  loyalty_tier,
  region,
  current_timestamp() AS effective_from
FROM raw_customer_updates;

CREATE OR REPLACE TEMPORARY VIEW customer_merge_source AS
  SELECT
    customer_id AS merge_key,
    customer_id, loyalty_tier, region, effective_from
  FROM staged_updates

  UNION ALL

  SELECT
    NULL AS merge_key,
    s.customer_id, s.loyalty_tier, s.region, s.effective_from
  FROM staged_updates s
  JOIN silver.customers_scd2 t
    ON s.customer_id = t.customer_id
   AND t.is_current = true
  WHERE t.loyalty_tier <> s.loyalty_tier OR t.region <> s.region;

MERGE INTO silver.customers_scd2 AS target
USING customer_merge_source AS source
ON target.customer_id = source.merge_key
   AND target.is_current = true

WHEN MATCHED AND (
    target.loyalty_tier <> source.loyalty_tier
    OR target.region <> source.region
  )
THEN UPDATE SET
    target.is_current   = false,
    target.effective_to = source.effective_from

WHEN NOT MATCHED
THEN INSERT (customer_id, loyalty_tier, region, effective_from, effective_to, is_current)
VALUES (source.customer_id, source.loyalty_tier, source.region, source.effective_from, NULL, true);
