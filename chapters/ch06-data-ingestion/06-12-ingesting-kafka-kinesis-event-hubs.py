# The Data Architect's Guide to Databricks | Chapter 6: Data Ingestion: Batch, Streaming, Auto Loader, and Lakeflow Pipelines | Ingesting from Kafka, Kinesis, and Event Hubs | Listing 6.12

from pyspark.sql.functions import col, from_json
from pyspark.sql.types import StructType, StringType, DoubleType

order_schema = (
    StructType()
    .add("order_id", StringType())
    .add("customer_id", StringType())
    .add("amount", DoubleType())
)

orders = (
    kafka_df
    .select(from_json(col("value").cast("string"), order_schema).alias("data"))
    .select("data.*")
)
