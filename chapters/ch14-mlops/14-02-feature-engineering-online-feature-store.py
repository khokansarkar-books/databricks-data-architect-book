# The Data Architect's Guide to Databricks | Chapter 14: MLOps on Databricks: MLflow, Feature Engineering, and Model Serving | Feature engineering and the Online Feature Store | Listing 14.2

from databricks.feature_engineering import FeatureEngineeringClient

fe = FeatureEngineeringClient()

fe.create_table(
    name="main.ml_features.customer_90d_features",
    primary_keys=["customer_id"],
    df=customer_features_df,
    description="Rolling 90-day purchase and engagement aggregates per customer, refreshed daily",
)

# On subsequent refreshes:
fe.write_table(
    name="main.ml_features.customer_90d_features",
    df=updated_features_df,
    mode="merge",
)
