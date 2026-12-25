# The Data Architect's Guide to Databricks | Chapter 6: Data Ingestion: Batch, Streaming, Auto Loader, and Lakeflow Pipelines | Lakeflow pipelines | Listing 6.4

from pyspark import pipelines as dp
from pyspark.sql.functions import col

@dp.table(
    comment="Raw orders landed from the source system, minimally parsed."
)
def orders_bronze():
    return (
        spark.readStream
        .format("cloudFiles")
        .option("cloudFiles.format", "json")
        .load("/Volumes/main/raw/landing/orders/")
    )

@dp.table(
    comment="Cleaned, deduplicated orders ready for downstream consumption."
)
def orders_silver():
    return (
        spark.readStream.table("orders_bronze")
        .where(col("order_id").isNotNull())
        .dropDuplicates(["order_id"])
    )
