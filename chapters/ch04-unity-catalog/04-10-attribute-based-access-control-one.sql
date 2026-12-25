-- The Data Architect's Guide to Databricks | Chapter 4: Unity Catalog: Unified Governance, Security, and Discovery | Row filters, column masks and ABAC › Attribute-based access control: one policy, many tables | Listing 4.10

-- 1. The masking logic, written once
CREATE FUNCTION prod.governance.mask_ssn(ssn STRING)
RETURNS STRING
RETURN CONCAT('XXX-XX-', RIGHT(ssn, 4));

-- 2. The tag that says what the column holds
ALTER TABLE prod.gold.employees
  ALTER COLUMN ssn SET TAGS ('pii' = 'ssn');

-- 3. One policy for the whole catalog
CREATE POLICY mask_all_ssn
ON CATALOG prod
COMMENT 'Mask SSNs for everyone except HR compliance'
COLUMN MASK prod.governance.mask_ssn
TO `account users` EXCEPT `hr_compliance`
FOR TABLES
MATCH COLUMNS has_tag_value('pii', 'ssn') AS ssn
ON COLUMN ssn;
