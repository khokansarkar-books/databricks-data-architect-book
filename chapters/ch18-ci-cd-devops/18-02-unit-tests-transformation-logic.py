# The Data Architect's Guide to Databricks | Chapter 18: CI/CD and DevOps for the Data Platform | Testing strategies for notebooks and pipelines › Unit tests for transformation logic | Listing 18.2

# src/transforms/silver_orders.py
from pyspark.sql import DataFrame
from pyspark.sql import functions as F

def dedupe_and_cast(bronze_df: DataFrame) -> DataFrame:
    return (
        bronze_df
        .withColumn("order_ts", F.to_timestamp("order_ts"))
        .withColumn("amount", F.col("amount").cast("decimal(18,2)"))
        .dropDuplicates(["order_id", "order_ts"])
    )
