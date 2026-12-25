-- The Data Architect's Guide to Databricks | Chapter 19: Reference Architectures and Case Studies | Financial services regulated-data architecture › Architecture overview | Listing 19.3

-- Business-line catalogs, not layer catalogs
CREATE CATALOG IF NOT EXISTS capital_markets;
CREATE SCHEMA IF NOT EXISTS capital_markets.bronze;
CREATE SCHEMA IF NOT EXISTS capital_markets.silver;
CREATE SCHEMA IF NOT EXISTS capital_markets.gold;

-- Information barrier: trading desk analysts cannot see retail banking data,
-- and vice versa, enforced at the catalog grant level
GRANT USE CATALOG, USE SCHEMA, SELECT ON CATALOG capital_markets
  TO `capital-markets-analysts`;

REVOKE ALL PRIVILEGES ON CATALOG retail_banking FROM `capital-markets-analysts`;
