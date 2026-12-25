-- The Data Architect's Guide to Databricks | Chapter 4: Unity Catalog: Unified Governance, Security, and Discovery | Row filters, column masks and ABAC › Column masks | Listing 4.9

CREATE OR REPLACE FUNCTION prod.gold.mask_ssn(ssn_col STRING)
RETURNS STRING
RETURN
  CASE
    WHEN IS_ACCOUNT_GROUP_MEMBER('hr_compliance') THEN ssn_col
    ELSE 'XXX-XX-' || RIGHT(ssn_col, 4)
  END;

ALTER TABLE prod.gold.employees
ALTER COLUMN ssn SET MASK prod.gold.mask_ssn;
