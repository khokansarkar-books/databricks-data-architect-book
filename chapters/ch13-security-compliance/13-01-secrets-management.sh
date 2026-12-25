# The Data Architect's Guide to Databricks | Chapter 13: Security, Compliance, and Governance at Scale | Secrets management | Listing 13.1

# Create a scope
databricks secrets create-scope enrichment-api

# Write a secret into it (value is prompted or piped in, never shown in shell history)
databricks secrets put-secret enrichment-api api-key

# Grant a group read access to the scope
databricks secrets put-acl enrichment-api data-engineers READ
