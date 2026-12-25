# The Data Architect's Guide to Databricks | Chapter 5: Medallion Architecture: Designing Bronze, Silver, and Gold | Silver layer: cleansing, conforming, and deduplication | Listing 5.3

from pyspark import pipelines as dp
from pyspark.sql import functions as F

@dp.table(name="silver.orders_clean")
@dp.expect_or_drop("valid_order_amount", "order_amount > 0")
@dp.expect("valid_email", r"email RLIKE '^[^@]+@[^@]+\\.[^@]+$'")
def orders_clean():
    return (
        spark.readStream.table("bronze.orders_raw")
        .withColumn("customer_status", F.lower(F.trim("customer_status")))
        .select("order_id", "customer_id", "customer_status",
                "order_amount", "email", "order_ts")
    )
