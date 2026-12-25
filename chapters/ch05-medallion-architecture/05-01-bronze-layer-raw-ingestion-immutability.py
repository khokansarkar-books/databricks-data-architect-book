# The Data Architect's Guide to Databricks | Chapter 5: Medallion Architecture: Designing Bronze, Silver, and Gold | Bronze layer: raw ingestion and immutability principles | Listing 5.1

# Bronze ingestion with Auto Loader: PySpark Structured Streaming
from pyspark.sql import functions as F

raw_df = (
    spark.readStream
        .format("cloudFiles")
        .option("cloudFiles.format", "json")
        .option("cloudFiles.schemaLocation", "/Volumes/main/ops/checkpoints/orders_bronze/schema")
        .option("cloudFiles.inferColumnTypes", "true")
        .load("/Volumes/main/raw/landing/orders/")
)

bronze_df = (
    raw_df
        .withColumn("_ingested_at", F.current_timestamp())
        .withColumn("_source_file", F.col("_metadata.file_path"))
)

(bronze_df.writeStream
    .format("delta")
    .option("checkpointLocation", "/Volumes/main/ops/checkpoints/orders_bronze/")
    .option("mergeSchema", "true")
    .trigger(availableNow=True)
    .toTable("main.bronze.orders_raw"))
