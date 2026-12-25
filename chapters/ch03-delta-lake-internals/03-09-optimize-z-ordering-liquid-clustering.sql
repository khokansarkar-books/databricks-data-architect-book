-- The Data Architect's Guide to Databricks | Chapter 3: Delta Lake Internals: The Transactional Backbone | OPTIMIZE, Z-ordering, and liquid clustering | Listing 3.9

CREATE TABLE sales_transactions (
  transaction_id BIGINT,
  transaction_date DATE,
  customer_id STRING,
  region STRING,
  amount DECIMAL(10,2)
)
CLUSTER BY (customer_id, transaction_date);

-- Or let Databricks choose and revise the keys from real query patterns.
-- Needs a Unity Catalog managed table with Predictive Optimization.
ALTER TABLE sales_transactions CLUSTER BY AUTO;
