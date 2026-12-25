-- The Data Architect's Guide to Databricks | Chapter 12: Performance Tuning and Cost Optimization | Table layout revisited: partitioning, Z-ordering, and liquid clustering | Listing 12.1

-- Liquid clustering: the recommended default for most new tables
CREATE TABLE main.gold.orders (
  order_id BIGINT,
  customer_id BIGINT,
  order_date DATE,
  amount DECIMAL(18,2)
)
CLUSTER BY (customer_id, order_date);
