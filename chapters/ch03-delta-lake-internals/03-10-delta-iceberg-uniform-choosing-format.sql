-- The Data Architect's Guide to Databricks | Chapter 3: Delta Lake Internals: The Transactional Backbone | Delta, Iceberg and UniForm: choosing a format for each table | Listing 3.10

CREATE TABLE sales_transactions (
  transaction_id BIGINT,
  transaction_date DATE,
  customer_id STRING,
  amount DECIMAL(10,2)
)
TBLPROPERTIES (
  'delta.columnMapping.mode' = 'name',
  'delta.enableIcebergCompatV2' = 'true',
  'delta.universalFormat.enabledFormats' = 'iceberg'
);
