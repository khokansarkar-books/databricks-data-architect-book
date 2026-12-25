# The Data Architect's Guide to Databricks | Chapter 14: MLOps on Databricks: MLflow, Feature Engineering, and Model Serving | Unity Catalog model registry | Listing 14.5

import mlflow

mlflow.set_registry_uri("databricks-uc")

mlflow.register_model(
    model_uri=model_info.model_uri,
    name="main.ml_models.churn_predictor",
)
