-- The Data Architect's Guide to Databricks | Chapter 4: Unity Catalog: Unified Governance, Security, and Discovery | External locations, storage credentials, and volumes | Listing 4.11

CREATE STORAGE CREDENTIAL uc_data_access_role
AWS_IAM_ROLE (ARN = 'arn:aws:iam::123456789012:role/unity-catalog-access-role');
