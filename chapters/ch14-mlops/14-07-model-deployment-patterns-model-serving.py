# The Data Architect's Guide to Databricks | Chapter 14: MLOps on Databricks: MLflow, Feature Engineering, and Model Serving | Model deployment patterns and Model Serving | Listing 14.7

import mlflow

model_uri = "models:/main.ml_models.churn_predictor@champion"
predict_udf = mlflow.pyfunc.spark_udf(spark, model_uri=model_uri, result_type="double")

scored_df = customers_df.withColumn("churn_score", predict_udf(*feature_columns))

scored_df.write.mode("overwrite").saveAsTable("main.ml_outputs.churn_scores")
