-- The Data Architect's Guide to Databricks | Chapter 9: Data Modeling for the Lakehouse | Dimensional modeling (star schemas) in Delta | Listing 9.1

CREATE TABLE gold.dim_customer (
  customer_sk BIGINT GENERATED ALWAYS AS IDENTITY,
  customer_id STRING NOT NULL,        -- natural/business key
  customer_name STRING,
  segment STRING,
  region STRING,
  effective_start_date DATE,
  effective_end_date DATE,
  is_current BOOLEAN
)
USING DELTA;
