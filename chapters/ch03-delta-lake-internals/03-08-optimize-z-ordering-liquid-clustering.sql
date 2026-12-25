-- The Data Architect's Guide to Databricks | Chapter 3: Delta Lake Internals: The Transactional Backbone | OPTIMIZE, Z-ordering, and liquid clustering | Listing 3.8

OPTIMIZE sales_transactions
ZORDER BY (customer_id, region);
