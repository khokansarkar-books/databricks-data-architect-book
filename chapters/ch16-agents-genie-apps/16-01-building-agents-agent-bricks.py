# The Data Architect's Guide to Databricks | Chapter 16: Agents, Genie and Databricks Apps | Building agents with Agent Bricks | Listing 16.1

import mlflow
from databricks_langchain import ChatDatabricks, UCFunctionToolkit, VectorSearchRetrieverTool
from langchain.agents import create_agent

CHAT_MODEL = "<your-chat-model>"     # see Chapter 15

mlflow.langchain.autolog()          # every model and tool call is traced

# Tool 1: a governed Unity Catalog function
order_tools = UCFunctionToolkit(
    function_names=["main.sales.get_order_status"]
).tools

# Tool 2: retrieval over the AI Search index built in Chapter 15.
# The class keeps its older name in this package.
search_docs = VectorSearchRetrieverTool(
    index_name="main.rag.docs_index",
    tool_name="search_docs",
    tool_description="Search product documentation for policy and how-to questions.",
)

support_agent = create_agent(
    model=ChatDatabricks(endpoint=CHAT_MODEL),
    tools=[*order_tools, search_docs],
    system_prompt=(
        "Answer only from tool results. If the tools do not contain "
        "the answer, say so and offer to hand over to a person."
    ),
)
