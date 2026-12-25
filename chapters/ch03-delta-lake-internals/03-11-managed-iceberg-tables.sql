-- The Data Architect's Guide to Databricks | Chapter 3: Delta Lake Internals: The Transactional Backbone | Delta, Iceberg and UniForm: choosing a format for each table › Managed Iceberg tables | Listing 3.11

-- Iceberg v3 adds deletion vectors, row lineage and the VARIANT type.
-- An Iceberg table upgraded to v3 cannot be downgraded.
CREATE TABLE main.sales.partner_orders (
  order_id BIGINT,
  order_ts TIMESTAMP,
  amount   DECIMAL(10,2)
)
USING iceberg
TBLPROPERTIES ('format-version' = 3);
