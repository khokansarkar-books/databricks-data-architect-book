-- The Data Architect's Guide to Databricks | Chapter 18: CI/CD and DevOps for the Data Platform | Observability, rollback, and release safety › Rollback strategy | Listing 18.11

-- Inspect what changed
SELECT * FROM prod_catalog.orders.silver_orders VERSION AS OF 42;

-- Restore the table to a known-good state
RESTORE TABLE prod_catalog.orders.silver_orders TO VERSION AS OF 42;
