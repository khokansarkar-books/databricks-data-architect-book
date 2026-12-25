-- The Data Architect's Guide to Databricks | Chapter 19: Reference Architectures and Case Studies | Financial services regulated-data architecture › Fine-grained access control | Listing 19.4

CREATE OR REPLACE FUNCTION mask_ssn(ssn STRING)
RETURNS STRING
RETURN CASE
  WHEN is_account_group_member('compliance_full_access') THEN ssn
  ELSE CONCAT('XXX-XX-', RIGHT(ssn, 4))
END;

ALTER TABLE retail_banking.silver.customer_profile
  ALTER COLUMN ssn SET MASK mask_ssn;
