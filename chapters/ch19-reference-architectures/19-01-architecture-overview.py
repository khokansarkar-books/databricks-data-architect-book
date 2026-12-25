# The Data Architect's Guide to Databricks | Chapter 19: Reference Architectures and Case Studies | Retail/e-commerce analytics reference architecture › Architecture overview | Listing 19.1

from pyspark import pipelines as dp
from pyspark.sql.functions import col

@dp.table(name="silver_transactions_clean")
@dp.expect_or_drop("valid_sku", "sku IS NOT NULL")
@dp.expect_or_drop("non_negative_price", "unit_price >= 0")
@dp.expect("reasonable_quantity", "quantity BETWEEN 1 AND 500")
def silver_transactions_clean():
    return (
        spark.readStream.table("bronze_pos_transactions")
        .join(spark.read.table("dim_store"), "store_id")
        .join(spark.read.table("dim_product"), "sku")
        .select(
            "transaction_id", "store_id", "sku", "quantity",
            "unit_price", col("event_ts").alias("transaction_ts"),
        )
    )
