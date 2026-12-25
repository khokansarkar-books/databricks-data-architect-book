-- The Data Architect's Guide to Databricks | Chapter 19: Reference Architectures and Case Studies | Enterprise data mesh with Unity Catalog as the backbone › Data products and discoverability | Listing 19.7

ALTER TABLE finance_domain.gold.revenue_recognized
  SET TAGS ('owner' = 'finance-data-team', 'status' = 'stable', 'sla' = 'daily-by-6am');

COMMENT ON TABLE finance_domain.gold.revenue_recognized IS
  'Recognized revenue by product line and region, refreshed daily.
   Source of truth for board-level revenue reporting. Owned by finance-data-team.';
