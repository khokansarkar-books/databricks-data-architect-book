# The Data Architect's Guide to Databricks | Chapter 20: The Road Ahead: Future Trends in Lakehouse Architecture | Evolving governance and compliance demands | Listing 20.3

from pyspark import pipelines as dp
from pyspark.sql.functions import col

@dp.table
@dp.expect_or_drop("valid_amount", "amount > 0")
@dp.expect("recent_event", "event_ts > current_date() - interval 7 days")
def transactions_clean():
    return (
        spark.readStream.table("main.sales.transactions_raw")
        .select("transaction_id", "customer_id", "amount", "event_ts")
    )
