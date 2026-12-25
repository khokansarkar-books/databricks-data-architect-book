-- The Data Architect's Guide to Databricks | Chapter 5: Medallion Architecture: Designing Bronze, Silver, and Gold | Slowly changing dimensions with MERGE | Listing 5.6

MERGE INTO silver.customers_scd2 AS target
USING (
  SELECT
    customer_id,
    loyalty_tier,
    region,
    current_timestamp() AS effective_from
  FROM staged_customer_updates
) AS source
ON target.customer_id = source.customer_id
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
