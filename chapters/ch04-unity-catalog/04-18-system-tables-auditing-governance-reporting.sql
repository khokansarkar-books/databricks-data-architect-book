-- The Data Architect's Guide to Databricks | Chapter 4: Unity Catalog: Unified Governance, Security, and Discovery | System tables for auditing and governance reporting | Listing 4.18

SELECT workspace_id, sku_name, SUM(usage_quantity) AS dbus
FROM system.billing.usage
WHERE usage_date >= date_trunc('month', current_date())
GROUP BY workspace_id, sku_name
ORDER BY dbus DESC;
