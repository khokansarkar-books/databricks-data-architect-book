# The Data Architect's Guide to Databricks | Chapter 16: Agents, Genie and Databricks Apps | Evaluation, guardrails and responsible AI | Listing 16.5

import mlflow
from mlflow.genai.scorers import Correctness, Guidelines, RelevanceToQuery, Safety

def ask(question: str) -> str:
    out = support_agent.invoke({"messages": [{"role": "user", "content": question}]})
    return out["messages"][-1].content

eval_data = [
    {
        "inputs": {"question": "Can I return an opened item?"},
        "expectations": {"expected_facts": ["Opened items can be returned within 14 days"]},
    },
    # ... at least 30 to 50 real questions
]

results = mlflow.genai.evaluate(
    data=eval_data,
    predict_fn=ask,
    scorers=[
        Correctness(),
        RelevanceToQuery(),
        Safety(),
        Guidelines(
            name="no_unsupported_claims",
            guidelines="The response must only state facts found in the retrieved context.",
        ),
    ],
)
print(results.metrics)
