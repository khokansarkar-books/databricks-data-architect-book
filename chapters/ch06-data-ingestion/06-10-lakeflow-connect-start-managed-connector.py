# The Data Architect's Guide to Databricks | Chapter 6: Data Ingestion: Batch, Streaming, Auto Loader, and Lakeflow Pipelines | CDC ingestion with MERGE and Change Data Feed › Lakeflow Connect: start with a managed connector | Listing 6.10

changes = (
    spark.readStream
    .format("delta")
    .option("readChangeFeed", "true")
    .option("startingVersion", 5)
    .table("main.silver.customers")
)
