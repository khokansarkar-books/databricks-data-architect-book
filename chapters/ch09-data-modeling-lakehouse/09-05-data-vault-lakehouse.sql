-- The Data Architect's Guide to Databricks | Chapter 9: Data Modeling for the Lakehouse | Data Vault on the Lakehouse | Listing 9.5

CREATE TABLE vault.sat_customer_details (
  customer_hk STRING NOT NULL,
  load_date TIMESTAMP NOT NULL,
  customer_name STRING,
  email STRING,
  segment STRING,
  hash_diff STRING,               -- hash of tracked attributes, for change detection
  record_source STRING
)
USING DELTA;
