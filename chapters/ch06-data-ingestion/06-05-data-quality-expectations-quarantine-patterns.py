# The Data Architect's Guide to Databricks | Chapter 6: Data Ingestion: Batch, Streaming, Auto Loader, and Lakeflow Pipelines | Data quality expectations and quarantine patterns | Listing 6.5

from pyspark import pipelines as dp
from pyspark.sql.functions import col

@dp.table
@dp.expect("reasonable_amount", "amount <= 10000")
@dp.expect_or_drop("valid_currency", "currency IN ('USD', 'EUR', 'GBP')")
@dp.expect_or_fail("order_id_not_null", "order_id IS NOT NULL")
def orders_silver():
    return spark.readStream.table("orders_bronze")
