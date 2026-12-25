-- The Data Architect's Guide to Databricks | Chapter 10: The Context Layer: Metric Views and Unity Ontology | What context is made of › Start with comments: the cheapest accuracy you can buy | Listing 10.1

-- Gold tables and columns that nobody has described
SELECT c.table_catalog, c.table_schema, c.table_name,
       COUNT(*) AS columns_total,
       COUNT_IF(COALESCE(c.comment, '') = '') AS columns_without_comment,
       MAX(COALESCE(t.comment, '') = '') AS table_without_comment
FROM system.information_schema.columns c
JOIN system.information_schema.tables  t
  ON  t.table_catalog = c.table_catalog
  AND t.table_schema  = c.table_schema
  AND t.table_name    = c.table_name
WHERE c.table_schema = 'gold'
GROUP BY ALL
HAVING columns_without_comment > 0 OR table_without_comment
ORDER BY columns_without_comment DESC;
