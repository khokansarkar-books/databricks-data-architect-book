# The Data Architect's Guide to Databricks | Chapter 14: MLOps on Databricks: MLflow, Feature Engineering, and Model Serving | Feature engineering and the Online Feature Store | Listing 14.4

from databricks.feature_engineering import FeatureEngineeringClient

fe = FeatureEngineeringClient()

# One store can serve many feature tables
fe.create_online_store(name="online-features", capacity="CU_1")

store = fe.get_online_store(name="online-features")
fe.publish_table(
    online_store=store,
    source_table_name="main.ml_features.customer_90d_features",
    online_table_name="main.ml_features.customer_90d_features_online",
)
