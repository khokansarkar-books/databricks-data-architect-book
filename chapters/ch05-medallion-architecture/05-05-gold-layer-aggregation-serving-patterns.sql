-- The Data Architect's Guide to Databricks | Chapter 5: Medallion Architecture: Designing Bronze, Silver, and Gold | Gold layer: aggregation and serving patterns | Listing 5.5

CREATE OR REFRESH MATERIALIZED VIEW gold.revenue_by_region_daily AS
SELECT
  o.order_date,
  c.region,
  SUM(o.order_amount)      AS total_revenue,
  COUNT(DISTINCT o.order_id) AS order_count,
  COUNT(DISTINCT o.customer_id) AS distinct_customers
FROM silver.orders_dedup o
JOIN silver.customers_conformed c
  ON o.customer_id = c.customer_id
GROUP BY o.order_date, c.region;
