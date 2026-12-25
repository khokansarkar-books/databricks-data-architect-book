# The Data Architect's Guide to Databricks | Chapter 11: Lakebase: Operational Data for the Lakehouse | Moving data: synced tables and the Change Data Feed | Listing 11.3

# Triggered and Continuous modes need a change data feed on the source
# ALTER TABLE main.gold.customer_risk_scores
#   SET TBLPROPERTIES (delta.enableChangeDataFeed = true);

databricks postgres create-synced-table \
  main.serving.customer_risk_scores \
  --json '{
    "spec": {
      "source_table_full_name": "main.gold.customer_risk_scores",
      "branch": "projects/orders-app/branches/production",
      "postgres_database": "orders_db",
      "primary_key_columns": ["customer_id"],
      "scheduling_policy": "TRIGGERED",
      "create_database_objects_if_missing": true
    }
  }'
