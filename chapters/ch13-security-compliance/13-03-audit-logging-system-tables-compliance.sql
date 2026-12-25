-- The Data Architect's Guide to Databricks | Chapter 13: Security, Compliance, and Governance at Scale | Audit logging and system tables for compliance reporting | Listing 13.3

SELECT
  event_time,
  user_identity.email                 AS acting_user,
  request_params.securable_full_name  AS securable,
  request_params.changes              AS changes,   -- grants added and removed
  source_ip_address
FROM system.access.audit
WHERE service_name = 'unityCatalog'
  AND action_name = 'updatePermissions'
  AND (request_params.securable_full_name = 'finance'
       OR request_params.securable_full_name LIKE 'finance.%')
  AND event_date >= current_date() - INTERVAL 90 DAYS
ORDER BY event_time DESC;
