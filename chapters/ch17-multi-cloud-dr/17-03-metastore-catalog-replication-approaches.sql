-- The Data Architect's Guide to Databricks | Chapter 17: Multi-Cloud, Multi-Workspace Architecture, and Disaster Recovery | Metastore and catalog replication approaches | Listing 17.3

-- Export effective grants on every table in a catalog via information_schema
SELECT grantee, table_schema, table_name, privilege_type
FROM sales_prod.information_schema.table_privileges
WHERE table_schema = 'sales';

-- Equivalent, scripted per-securable using SHOW GRANTS where information_schema
-- coverage isn't sufficient (e.g., catalog- or schema-level grants):
SHOW GRANTS ON CATALOG sales_prod;
SHOW GRANTS ON SCHEMA sales_prod.sales;
