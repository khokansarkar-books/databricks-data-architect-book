# The Data Architect's Guide to Databricks | Chapter 7: Compute Architecture: Clusters, Photon, SQL Warehouses, and Serverless | SQL warehouses: classic, pro, and serverless | Listing 7.2

databricks warehouses create --json '{
  "name": "bi-team-warehouse",
  "cluster_size": "Medium",
  "warehouse_type": "PRO",
  "min_num_clusters": 1,
  "max_num_clusters": 4,
  "auto_stop_mins": 30,
  "enable_photon": true
}'
