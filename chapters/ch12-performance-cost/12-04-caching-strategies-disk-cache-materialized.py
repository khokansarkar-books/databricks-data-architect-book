# The Data Architect's Guide to Databricks | Chapter 12: Performance Tuning and Cost Optimization | Caching strategies: disk cache and materialized views | Listing 12.4

df = spark.table("main.silver.transactions").filter("txn_date >= '2026-01-01'")
df.cache()
df.count()  # triggers the cache to materialize
