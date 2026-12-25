-- The Data Architect's Guide to Databricks | Chapter 3: Delta Lake Internals: The Transactional Backbone | Time travel, VACUUM, and retention | Listing 3.4

-- Choose the window first: here, 30 days of time travel
ALTER TABLE sales_transactions SET TBLPROPERTIES (
  'delta.deletedFileRetentionDuration' = 'interval 30 days',
  'delta.logRetentionDuration'         = 'interval 30 days'
);

-- See what would be deleted, without deleting it
VACUUM sales_transactions DRY RUN;

-- Remove unreferenced files that are older than the table's window
VACUUM sales_transactions;
