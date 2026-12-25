# The Data Architect's Guide to Databricks | Chapter 15: Generative AI Foundations: Models, Search, RAG and Unity Gateway | AI Search and embeddings on your data | Listing 15.3

results = client.get_index(index_name="main.rag.docs_index").similarity_search(
    query_text="How do I enable Change Data Feed on a table?",
    columns=["chunk_id", "chunk_text", "source_url"],
    query_type="HYBRID",           # vector similarity plus keyword match
    num_results=5,
)
