-- The Data Architect's Guide to Databricks | Chapter 3: Delta Lake Internals: The Transactional Backbone | Schema enforcement and schema evolution | Listing 3.6

-- Or session-wide, useful inside a notebook doing iterative development
SET spark.databricks.delta.schema.autoMerge.enabled = true;
