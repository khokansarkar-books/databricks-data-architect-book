-- The Data Architect's Guide to Databricks | Chapter 12: Performance Tuning and Cost Optimization | Cost attribution with tags and system tables | Listing 12.7

SELECT
  u.billing_origin_product            AS product,
  u.usage_metadata.job_id             AS job_id,
  u.custom_tags['team']               AS team,
  ROUND(SUM(u.usage_quantity
            * p.pricing.effective_list.default), 2) AS list_cost_usd
FROM system.billing.usage u
JOIN system.billing.list_prices p
  ON  u.sku_name = p.sku_name
  AND u.cloud    = p.cloud
  AND u.usage_start_time >= p.price_start_time
  AND (p.price_end_time IS NULL OR u.usage_start_time < p.price_end_time)
WHERE u.usage_date >= date_sub(current_date(), 30)
GROUP BY ALL
ORDER BY list_cost_usd DESC;
