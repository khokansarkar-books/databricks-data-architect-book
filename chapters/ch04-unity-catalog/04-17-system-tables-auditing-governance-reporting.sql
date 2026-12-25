-- The Data Architect's Guide to Databricks | Chapter 4: Unity Catalog: Unified Governance, Security, and Discovery | System tables for auditing and governance reporting | Listing 4.17

SELECT event_time, user_identity.email, action_name, request_params
FROM system.access.audit
WHERE action_name = 'createTable'
  AND event_date >= current_date() - INTERVAL 7 DAYS
ORDER BY event_time DESC;
