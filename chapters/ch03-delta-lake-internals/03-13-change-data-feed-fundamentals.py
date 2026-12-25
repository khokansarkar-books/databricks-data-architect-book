# The Data Architect's Guide to Databricks | Chapter 3: Delta Lake Internals: The Transactional Backbone | Change Data Feed fundamentals | Listing 3.13

changes_df = (spark.read.format("delta")
    .option("readChangeFeed", "true")
    .option("startingVersion", 40)
    .option("endingVersion", 45)
    .table("sales_transactions"))

changes_df.select("customer_id", "amount", "_change_type", "_commit_version", "_commit_timestamp").show()
