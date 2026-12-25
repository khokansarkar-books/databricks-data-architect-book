-- The Data Architect's Guide to Databricks | Chapter 3: Delta Lake Internals: The Transactional Backbone | Change Data Feed fundamentals | Listing 3.12

ALTER TABLE sales_transactions
SET TBLPROPERTIES (delta.enableChangeDataFeed = true);
