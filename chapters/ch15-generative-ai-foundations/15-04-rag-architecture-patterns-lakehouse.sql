-- The Data Architect's Guide to Databricks | Chapter 15: Generative AI Foundations: Models, Search, RAG and Unity Gateway | RAG architecture patterns on the Lakehouse | Listing 15.4

CREATE OR REFRESH STREAMING TABLE main.rag.docs_parsed AS
SELECT
  path,
  ai_parse_document(content) AS parsed,
  current_timestamp()        AS parsed_at
FROM STREAM read_files(
  '/Volumes/main/rag/source_docs/',
  format => 'binaryFile'
);
