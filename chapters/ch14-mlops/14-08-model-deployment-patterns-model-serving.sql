-- The Data Architect's Guide to Databricks | Chapter 14: MLOps on Databricks: MLflow, Feature Engineering, and Model Serving | Model deployment patterns and Model Serving | Listing 14.8

SELECT
  customer_id,
  ai_query('churn-predictor-endpoint', named_struct(
      'avg_purchase_amt_90d', avg_purchase_amt_90d,
      'num_sessions_90d', num_sessions_90d
  )) AS churn_score
FROM main.ml_features.customer_90d_features
