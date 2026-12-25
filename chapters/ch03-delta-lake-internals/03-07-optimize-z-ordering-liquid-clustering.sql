-- The Data Architect's Guide to Databricks | Chapter 3: Delta Lake Internals: The Transactional Backbone | OPTIMIZE, Z-ordering, and liquid clustering | Listing 3.7

OPTIMIZE sales_transactions;

-- Only compact files touching recent partitions, to bound the cost
OPTIMIZE sales_transactions WHERE transaction_date >= '2026-07-01';
