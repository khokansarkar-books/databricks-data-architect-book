# The Data Architect's Guide to Databricks | Chapter 6: Data Ingestion: Batch, Streaming, Auto Loader, and Lakeflow Pipelines | CDC ingestion with MERGE and Change Data Feed › Lakeflow Connect: start with a managed connector | Listing 6.8

from pyspark.sql import functions as F
from pyspark.sql.window import Window

def upsert_customers(micro_batch_df, batch_id):
    # A batch can hold several changes for one customer. MERGE fails if two
    # source rows match one target row, so keep only the newest change.
    newest = Window.partitionBy("customer_id").orderBy(F.col("sequence_num").desc())
    latest = (
        micro_batch_df
        .withColumn("rn", F.row_number().over(newest))
        .filter("rn = 1")
        .drop("rn")
    )
    latest.createOrReplaceTempView("customer_changes")
    latest.sparkSession.sql("""
        MERGE INTO main.silver.customers AS target
        USING customer_changes AS source
        ON target.customer_id = source.customer_id
        WHEN MATCHED AND source.op_type = 'DELETE'
             AND source.sequence_num > target.sequence_num THEN DELETE
        WHEN MATCHED AND source.sequence_num > target.sequence_num THEN UPDATE SET *
        WHEN NOT MATCHED AND source.op_type != 'DELETE' THEN INSERT *
    """)

(
    change_stream.writeStream
    .foreachBatch(upsert_customers)
    .option("checkpointLocation", "/Volumes/main/silver/_checkpoints/customers")
    .trigger(availableNow=True)
    .start()
)
