-- The Data Architect's Guide to Databricks | Chapter 9: Data Modeling for the Lakehouse | Data Vault on the Lakehouse | Listing 9.3

CREATE TABLE vault.hub_customer (
  customer_hk STRING NOT NULL,    -- hash key of business key
  customer_id STRING NOT NULL,    -- natural/business key
  load_date TIMESTAMP,
  record_source STRING
)
USING DELTA;
