# The Data Architect's Guide to Databricks | Chapter 18: CI/CD and DevOps for the Data Platform | Testing strategies for notebooks and pipelines › Data quality and expectation tests | Listing 18.5

from pyspark import pipelines as dp
from pyspark.sql.functions import col

@dp.table(name="silver_orders")
@dp.expect_or_drop("valid_amount", "amount > 0")
@dp.expect_or_fail("valid_order_id", "order_id IS NOT NULL")
def silver_orders():
    return (
        spark.readStream.table("bronze_orders")
        .withColumn("amount", col("amount").cast("decimal(18,2)"))
    )
