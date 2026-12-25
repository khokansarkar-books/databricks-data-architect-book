-- The Data Architect's Guide to Databricks | Chapter 2: Inside the Databricks Platform: Control Plane, Compute Plane, and Workspaces | Core services: from notebooks to agents | Listing 2.3

SELECT region, SUM(order_total) AS revenue
FROM sales.gold.orders
WHERE order_date >= DATE '2026-01-01'
GROUP BY region
ORDER BY revenue DESC;
