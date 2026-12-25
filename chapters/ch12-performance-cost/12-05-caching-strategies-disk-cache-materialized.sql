-- The Data Architect's Guide to Databricks | Chapter 12: Performance Tuning and Cost Optimization | Caching strategies: disk cache and materialized views | Listing 12.5

CREATE MATERIALIZED VIEW main.gold.daily_revenue_by_region AS
SELECT region, order_date, SUM(amount) AS total_revenue
FROM main.gold.orders
GROUP BY region, order_date;
