# The Data Architect's Guide to Databricks | Chapter 13: Security, Compliance, and Governance at Scale | Secrets management | Listing 13.2

api_key = dbutils.secrets.get(scope="enrichment-api", key="api-key")

resp = requests.get(
    "https://enrichment.example.com/lookup",
    headers={"Authorization": f"Bearer {api_key}"}
)
