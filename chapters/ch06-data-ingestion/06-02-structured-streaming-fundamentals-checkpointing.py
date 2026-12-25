# The Data Architect's Guide to Databricks | Chapter 6: Data Ingestion: Batch, Streaming, Auto Loader, and Lakeflow Pipelines | Structured Streaming fundamentals and checkpointing | Listing 6.2

from pyspark.sql.functions import window, col

events = (
    spark.readStream
    .format("cloudFiles")
    .option("cloudFiles.format", "json")
    .option("cloudFiles.schemaLocation", "/Volumes/main/raw/_schemas/clicks")
    .load("/Volumes/main/raw/landing/clicks/")
)

click_counts = (
    events
    .withWatermark("event_time", "10 minutes")
    .groupBy(window(col("event_time"), "5 minutes"), col("page_id"))
    .count()
)

(
    click_counts.writeStream
    .format("delta")
    .option("checkpointLocation", "/Volumes/main/silver/_checkpoints/click_counts")
    .outputMode("append")
    .trigger(processingTime="1 minute")
    .toTable("main.silver.click_counts_5min")
)
