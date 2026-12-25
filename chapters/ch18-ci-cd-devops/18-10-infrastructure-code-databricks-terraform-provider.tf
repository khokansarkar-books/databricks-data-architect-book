# The Data Architect's Guide to Databricks | Chapter 18: CI/CD and DevOps for the Data Platform | Infrastructure as code with the Databricks Terraform provider | Listing 18.10

resource "databricks_catalog" "prod" {
  name    = "prod_catalog"
  comment = "Production catalog for the orders data platform"
}

resource "databricks_schema" "orders" {
  catalog_name = databricks_catalog.prod.name
  name         = "orders"
  comment      = "Orders domain tables"
}

resource "databricks_grants" "orders_schema_grants" {
  schema = "${databricks_catalog.prod.name}.${databricks_schema.orders.name}"

  grant {
    principal  = "data-engineers"
    privileges = ["USE_SCHEMA", "CREATE_TABLE", "MODIFY", "SELECT"]
  }

  grant {
    principal  = "analysts"
    privileges = ["USE_SCHEMA", "SELECT"]
  }
}

resource "databricks_cluster_policy" "etl_policy" {
  name = "standard-etl-policy"
  definition = jsonencode({
    "spark_version" : {
      "type" : "fixed",
      "value" : "17.3.x-scala2.13"
    },
    "node_type_id" : {
      "type" : "allowlist",
      "values" : ["Standard_D4ds_v5", "Standard_D8ds_v5"]
    },
    "autotermination_minutes" : {
      "type" : "fixed",
      "value" : 30
    }
  })
}
