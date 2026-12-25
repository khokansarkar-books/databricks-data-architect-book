-- The Data Architect's Guide to Databricks | Chapter 2: Inside the Databricks Platform: Control Plane, Compute Plane, and Workspaces | Account console vs. workspace-level administration | Listing 2.1

-- Run by a data steward inside a workspace. The catalog and the group
-- were both set up at the account level.
GRANT USE CATALOG ON CATALOG sales TO `analytics_team`;
GRANT USE SCHEMA ON SCHEMA sales.gold TO `analytics_team`;
GRANT SELECT ON TABLE sales.gold.orders TO `analytics_team`;
