-- The Data Architect's Guide to Databricks | Chapter 6: Data Ingestion: Batch, Streaming, Auto Loader, and Lakeflow Pipelines | CDC ingestion with MERGE and Change Data Feed › Lakeflow Connect: start with a managed connector | Listing 6.7

-- customer_changes must hold at most one row per customer_id
MERGE INTO main.silver.customers AS target
USING customer_changes AS source
ON target.customer_id = source.customer_id
WHEN MATCHED AND source.op_type = 'DELETE'
     AND source.sequence_num > target.sequence_num THEN
  DELETE
WHEN MATCHED AND source.sequence_num > target.sequence_num THEN
  UPDATE SET *
WHEN NOT MATCHED AND source.op_type != 'DELETE' THEN
  INSERT *
