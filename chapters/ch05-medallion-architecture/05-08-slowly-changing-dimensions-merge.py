# The Data Architect's Guide to Databricks | Chapter 5: Medallion Architecture: Designing Bronze, Silver, and Gold | Slowly changing dimensions with MERGE | Listing 5.8

from pyspark import pipelines as dp

dp.create_streaming_table("silver.customers_scd2")

dp.create_auto_cdc_flow(
    target="silver.customers_scd2",
    source="bronze.customer_changes",
    keys=["customer_id"],
    sequence_by="change_ts",
    stored_as_scd_type=2
)
