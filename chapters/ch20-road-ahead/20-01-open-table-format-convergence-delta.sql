-- The Data Architect's Guide to Databricks | Chapter 20: The Road Ahead: Future Trends in Lakehouse Architecture | Open table format convergence: Delta and Iceberg interoperability | Listing 20.1

-- A Delta table that Iceberg clients can read
CREATE TABLE main.sales.transactions (
  transaction_id BIGINT,
  customer_id    BIGINT,
  amount         DECIMAL(10,2),
  event_ts       TIMESTAMP
)
TBLPROPERTIES (
  'delta.universalFormat.enabledFormats' = 'iceberg',
  'delta.enableIcebergCompatV3'          = 'true'
);

-- An Iceberg table that Iceberg clients can read and write
CREATE TABLE main.sales.partner_transactions (
  transaction_id BIGINT,
  amount         DECIMAL(10,2)
)
USING iceberg;
