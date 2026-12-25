# The Data Architect's Guide to Databricks | Chapter 6: Data Ingestion: Batch, Streaming, Auto Loader, and Lakeflow Pipelines | Data quality expectations and quarantine patterns | Listing 6.6

from pyspark import pipelines as dp
from pyspark.sql.functions import col, expr

VALID_ORDER = "order_id IS NOT NULL AND amount >= 0"

@dp.table
def orders_valid():
    return spark.readStream.table("orders_bronze").where(expr(VALID_ORDER))

@dp.table
def orders_quarantine():
    return spark.readStream.table("orders_bronze").where(~expr(VALID_ORDER))
