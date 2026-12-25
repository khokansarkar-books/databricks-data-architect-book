-- The Data Architect's Guide to Databricks | Chapter 6: Data Ingestion: Batch, Streaming, Auto Loader, and Lakeflow Pipelines | CDC ingestion with MERGE and Change Data Feed › Lakeflow Connect: start with a managed connector | Listing 6.9

SELECT * FROM table_changes('main.silver.customers', 5, 10)
