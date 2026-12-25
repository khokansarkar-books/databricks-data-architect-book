-- The Data Architect's Guide to Databricks | Chapter 1: The Lakehouse Paradigm: Why Architecture Matters Now | Emergence of open table formats | Listing 1.1

-- Atomic, transactional update directly on lake-backed data
MERGE INTO customers AS target
USING customer_updates AS source
ON target.customer_id = source.customer_id
WHEN MATCHED THEN
  UPDATE SET target.email = source.email,
             target.updated_at = source.updated_at
WHEN NOT MATCHED THEN
  INSERT (customer_id, email, updated_at)
  VALUES (source.customer_id, source.email, source.updated_at);
