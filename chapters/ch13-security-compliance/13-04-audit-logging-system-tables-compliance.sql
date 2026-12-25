-- The Data Architect's Guide to Databricks | Chapter 13: Security, Compliance, and Governance at Scale | Audit logging and system tables for compliance reporting | Listing 13.4

SELECT
  event_time,
  user_identity.email AS reader,
  request_params.full_name_arg AS table_name,
  source_ip_address
FROM system.access.audit
WHERE service_name = 'unityCatalog'
  AND action_name = 'getTable'
  AND request_params.full_name_arg = 'clinical.patient_records.phi_encounters'
  AND event_date >= current_date() - INTERVAL 30 DAYS
ORDER BY event_time DESC;
