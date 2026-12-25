-- The Data Architect's Guide to Databricks | Chapter 12: Performance Tuning and Cost Optimization | File size health checks | Listing 12.2

OPTIMIZE main.gold.orders
WHERE order_date >= current_date() - INTERVAL 7 DAYS;
