# The Data Architect's Guide to Databricks | Chapter 6: Data Ingestion: Batch, Streaming, Auto Loader, and Lakeflow Pipelines | Structured Streaming fundamentals and checkpointing › Real-Time Mode: when micro-batches are too slow | Listing 6.3

query = (
    enriched_events.writeStream
    .format("kafka")
    .option("kafka.bootstrap.servers", "broker1:9092")
    .option("topic", "fraud-alerts")
    .option("checkpointLocation", "/Volumes/main/ops/checkpoints/fraud_alerts")
    .outputMode("update")
    .trigger(realTime="5 minutes")   # checkpoint interval, not the latency
    .start()
)
