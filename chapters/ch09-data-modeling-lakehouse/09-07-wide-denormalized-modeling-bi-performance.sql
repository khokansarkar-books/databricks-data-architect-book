-- The Data Architect's Guide to Databricks | Chapter 9: Data Modeling for the Lakehouse | Wide/denormalized modeling for BI performance | Listing 9.7

CREATE TABLE gold.orders_wide (
  order_id STRING,
  order_timestamp TIMESTAMP,
  order_amount DECIMAL(18,2),
  customer_id STRING,
  customer_name STRING,
  customer_segment STRING,
  customer_region STRING,
  product_id STRING,
  product_name STRING,
  product_category STRING,
  store_id STRING,
  store_region STRING
)
USING DELTA
CLUSTER BY (order_timestamp, customer_region);
