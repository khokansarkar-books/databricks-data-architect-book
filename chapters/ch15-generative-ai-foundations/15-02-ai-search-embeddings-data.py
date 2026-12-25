# The Data Architect's Guide to Databricks | Chapter 15: Generative AI Foundations: Models, Search, RAG and Unity Gateway | AI Search and embeddings on your data | Listing 15.2

# %pip install databricks-ai-search
from databricks.ai_search.client import AISearchClient

client = AISearchClient()

client.create_delta_sync_index(
    endpoint_name="prod_ai_search",
    index_name="main.rag.docs_index",
    source_table_name="main.rag.docs_chunks",
    pipeline_type="TRIGGERED",     # or CONTINUOUS for near-real-time sync
    primary_key="chunk_id",
    embedding_source_column="chunk_text",
    embedding_model_endpoint_name="databricks-qwen3-embedding-0-6b",
)
