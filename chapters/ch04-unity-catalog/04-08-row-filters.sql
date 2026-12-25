-- The Data Architect's Guide to Databricks | Chapter 4: Unity Catalog: Unified Governance, Security, and Discovery | Row filters, column masks and ABAC › Row filters | Listing 4.8

CREATE OR REPLACE FUNCTION prod.gold.region_row_filter(region_col STRING)
RETURNS BOOLEAN
RETURN
  IS_ACCOUNT_GROUP_MEMBER('global_sales_admins')
  OR region_col = (
    SELECT region FROM prod.gold.user_region_map
    WHERE username = current_user()
  );

ALTER TABLE prod.gold.regional_sales
SET ROW FILTER prod.gold.region_row_filter ON (region);
