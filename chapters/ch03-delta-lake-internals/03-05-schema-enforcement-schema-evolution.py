# The Data Architect's Guide to Databricks | Chapter 3: Delta Lake Internals: The Transactional Backbone | Schema enforcement and schema evolution | Listing 3.5

# Batch write: allow new columns to be added to the target table
(df.write
   .format("delta")
   .mode("append")
   .option("mergeSchema", "true")
   .saveAsTable("sales_transactions"))
