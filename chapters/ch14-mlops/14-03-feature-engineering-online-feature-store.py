# The Data Architect's Guide to Databricks | Chapter 14: MLOps on Databricks: MLflow, Feature Engineering, and Model Serving | Feature engineering and the Online Feature Store | Listing 14.3

from databricks.feature_engineering import FeatureLookup

feature_lookups = [
    FeatureLookup(
        table_name="main.ml_features.customer_90d_features",
        feature_names=["avg_purchase_amt_90d", "num_sessions_90d", "days_since_last_order"],
        lookup_key="customer_id",
    ),
    FeatureLookup(
        table_name="main.ml_features.customer_lifetime_features",
        feature_names=["customer_tenure_days", "loyalty_tier"],
        lookup_key="customer_id",
    ),
]

training_set = fe.create_training_set(
    df=labels_df,               # just customer_id + label, no feature columns needed
    feature_lookups=feature_lookups,
    label="churned",
)

training_df = training_set.load_df()
