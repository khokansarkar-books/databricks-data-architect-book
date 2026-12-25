-- The Data Architect's Guide to Databricks | Chapter 10: The Context Layer: Metric Views and Unity Ontology | Designing metric views that last › Testing a metric | Listing 10.5

-- Returns a row, and fails the check, if any closed month is off by more than 0.1%
WITH ours AS (
  SELECT date_trunc('MONTH', order_date) AS month,
         MEASURE(total_revenue)          AS revenue
  FROM gold.orders_metrics
  GROUP BY ALL
)
SELECT o.month, o.revenue, f.revenue AS signed_off
FROM ours o
JOIN finance.signed_off_revenue f ON f.month = o.month
WHERE ABS(o.revenue - f.revenue) > 0.001 * ABS(f.revenue);
