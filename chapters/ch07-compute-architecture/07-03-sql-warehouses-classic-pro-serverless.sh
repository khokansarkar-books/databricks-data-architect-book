# The Data Architect's Guide to Databricks | Chapter 7: Compute Architecture: Clusters, Photon, SQL Warehouses, and Serverless | SQL warehouses: classic, pro, and serverless | Listing 7.3

databricks warehouses create --json '{
  "name": "analyst-serverless-warehouse",
  "cluster_size": "Medium",
  "warehouse_type": "PRO",
  "enable_serverless_compute": true,
  "min_num_clusters": 1,
  "max_num_clusters": 6,
  "auto_stop_mins": 5
}'
