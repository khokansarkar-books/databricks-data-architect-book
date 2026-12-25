# The Data Architect's Guide to Databricks | Chapter 15: Generative AI Foundations: Models, Search, RAG and Unity Gateway | The AI building blocks and Foundation Model APIs | Listing 15.1

from databricks.sdk import WorkspaceClient

w = WorkspaceClient()

# One setting to change when a model is retired. Pick a current model in the
# AI Playground or under Unity Gateway, then paste its endpoint name here.
CHAT_MODEL = "<your-chat-model>"

client = w.serving_endpoints.get_open_ai_client()
response = client.chat.completions.create(
    model=CHAT_MODEL,
    messages=[
        {"role": "system", "content": "You are a concise data-platform assistant."},
        {"role": "user", "content": "In one sentence, what is Unity Catalog for?"},
    ],
    max_tokens=200,
)
print(response.choices[0].message.content)
