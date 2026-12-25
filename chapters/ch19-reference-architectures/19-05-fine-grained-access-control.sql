-- The Data Architect's Guide to Databricks | Chapter 19: Reference Architectures and Case Studies | Financial services regulated-data architecture › Fine-grained access control | Listing 19.5

CREATE OR REPLACE FUNCTION rm_portfolio_filter(account_owner_rm STRING)
RETURNS BOOLEAN
RETURN account_owner_rm = current_user()
       OR is_account_group_member('compliance_full_access');

ALTER TABLE retail_banking.silver.customer_profile
  SET ROW FILTER rm_portfolio_filter ON (relationship_manager_id);
