-- The Data Architect's Guide to Databricks | Chapter 17: Multi-Cloud, Multi-Workspace Architecture, and Disaster Recovery | Cross-region replication of Delta tables | Listing 17.1

-- Runs in the DR region's workspace. prod_shared is the primary region's
-- catalog, shared to this metastore with OpenSharing. The first run copies
-- everything; later runs copy only files that changed.
CREATE OR REPLACE TABLE dr_catalog.sales.orders
DEEP CLONE prod_shared.sales.orders;
