# The Data Architect's Guide to Databricks | Chapter 9: Data Modeling for the Lakehouse | Data Vault on the Lakehouse | Listing 9.6

from pyspark.sql import functions as F

incoming = (spark.read.table("bronze.customer_raw")
    .withColumn("customer_hk", F.sha2("customer_id", 256))
    .withColumn("hash_diff", F.sha2(
        F.concat_ws("||", "customer_name", "email", "segment"), 256))
    .withColumn("load_date", F.current_timestamp())
    .withColumn("record_source", F.lit("crm_system")))

incoming.createOrReplaceTempView("incoming_sat")

spark.sql("""
MERGE INTO vault.sat_customer_details AS target
USING (
  SELECT i.* FROM incoming_sat i
  LEFT ANTI JOIN vault.sat_customer_details t
    ON i.customer_hk = t.customer_hk AND i.hash_diff = t.hash_diff
) AS source
ON target.customer_hk = source.customer_hk
   AND target.load_date = source.load_date
WHEN NOT MATCHED THEN INSERT *
""")
