# The Data Architect's Guide to Databricks | Chapter 14: MLOps on Databricks: MLflow, Feature Engineering, and Model Serving | Model deployment patterns and Model Serving | Listing 14.6

from databricks.sdk import WorkspaceClient
from databricks.sdk.service.serving import EndpointCoreConfigInput, ServedEntityInput
from mlflow import MlflowClient

w = WorkspaceClient()
MODEL = "main.ml_models.churn_predictor"

# Look up the number behind the alias. The endpoint needs the number.
version = MlflowClient(registry_uri="databricks-uc") \
    .get_model_version_by_alias(MODEL, "champion").version

w.serving_endpoints.create(
    name="churn-predictor-endpoint",
    config=EndpointCoreConfigInput(
        served_entities=[
            ServedEntityInput(
                entity_name=MODEL,
                entity_version=str(version),
                workload_size="Small",
                scale_to_zero_enabled=True,
            )
        ]
    ),
)
