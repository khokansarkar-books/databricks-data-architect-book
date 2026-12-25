# The Data Architect's Guide to Databricks | Chapter 17: Multi-Cloud, Multi-Workspace Architecture, and Disaster Recovery | Metastore and catalog replication approaches | Listing 17.2

resource "databricks_catalog" "sales_prod" {
  provider = databricks.dr_workspace
  name     = "sales_prod"
  storage_root = "abfss://dr-container@drstorage.dfs.core.windows.net/sales_prod"
}

resource "databricks_grants" "sales_prod_grants" {
  provider = databricks.dr_workspace
  catalog  = databricks_catalog.sales_prod.name
  grant {
    principal  = "data-engineers"
    privileges = ["USE_CATALOG", "USE_SCHEMA", "SELECT"]
  }
}
