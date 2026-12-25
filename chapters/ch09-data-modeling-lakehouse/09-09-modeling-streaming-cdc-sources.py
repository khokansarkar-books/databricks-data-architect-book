# The Data Architect's Guide to Databricks | Chapter 9: Data Modeling for the Lakehouse | Modeling for streaming and CDC sources | Listing 9.9

from pyspark import pipelines as dp

dp.create_streaming_table("silver.customer_scd2")

dp.create_auto_cdc_flow(
    target="silver.customer_scd2",
    source="bronze.customer_cdc_events",
    keys=["customer_id"],
    sequence_by="cdc_timestamp",
    apply_as_deletes="operation = 'DELETE'",
    stored_as_scd_type=2
)
