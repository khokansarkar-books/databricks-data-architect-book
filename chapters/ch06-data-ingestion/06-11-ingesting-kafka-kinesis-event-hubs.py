# The Data Architect's Guide to Databricks | Chapter 6: Data Ingestion: Batch, Streaming, Auto Loader, and Lakeflow Pipelines | Ingesting from Kafka, Kinesis, and Event Hubs | Listing 6.11

kafka_df = (
    spark.readStream
    .format("kafka")
    .option("kafka.bootstrap.servers", "broker1:9092,broker2:9092")
    .option("subscribe", "orders-topic")
    .option("startingOffsets", "earliest")
    .load()
)
