-- The Data Architect's Guide to Databricks | Chapter 9: Data Modeling for the Lakehouse | Data Vault on the Lakehouse | Listing 9.4

CREATE TABLE vault.link_order (
  order_hk STRING NOT NULL,
  customer_hk STRING NOT NULL,
  product_hk STRING NOT NULL,
  store_hk STRING NOT NULL,
  load_date TIMESTAMP,
  record_source STRING
)
USING DELTA;
