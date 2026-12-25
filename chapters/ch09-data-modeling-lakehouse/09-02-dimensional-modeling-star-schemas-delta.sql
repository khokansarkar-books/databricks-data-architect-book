-- The Data Architect's Guide to Databricks | Chapter 9: Data Modeling for the Lakehouse | Dimensional modeling (star schemas) in Delta | Listing 9.2

CREATE TABLE gold.fact_orders (
  order_sk BIGINT,
  customer_sk BIGINT,
  product_sk BIGINT,
  date_sk INT,
  order_amount DECIMAL(18,2),
  quantity INT,
  order_timestamp TIMESTAMP
)
USING DELTA
CLUSTER BY (date_sk, customer_sk);
