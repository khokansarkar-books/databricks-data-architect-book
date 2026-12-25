-- The Data Architect's Guide to Databricks | Chapter 5: Medallion Architecture: Designing Bronze, Silver, and Gold | Bronze layer: raw ingestion and immutability principles | Listing 5.2

CREATE OR REFRESH STREAMING TABLE bronze.orders_raw
AS SELECT
  *,
  current_timestamp() AS _ingested_at,
  _metadata.file_path AS _source_file
FROM STREAM read_files(
  '/Volumes/main/raw/landing/orders/',
  format => 'json'
);
