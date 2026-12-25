-- The Data Architect's Guide to Databricks | Chapter 3: Delta Lake Internals: The Transactional Backbone | Time travel, VACUUM, and retention | Listing 3.3

-- Query a table as of a specific version
SELECT * FROM sales_transactions VERSION AS OF 42;

-- Query a table as of a timestamp
SELECT * FROM sales_transactions TIMESTAMP AS OF '2026-07-01 00:00:00';

-- Equivalent PySpark
df = spark.read.option("versionAsOf", 42).table("sales_transactions")
df = spark.read.option("timestampAsOf", "2026-07-01").table("sales_transactions")
