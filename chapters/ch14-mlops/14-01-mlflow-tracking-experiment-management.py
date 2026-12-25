# The Data Architect's Guide to Databricks | Chapter 14: MLOps on Databricks: MLflow, Feature Engineering, and Model Serving | MLflow tracking and experiment management | Listing 14.1

import mlflow
from sklearn.ensemble import RandomForestClassifier
from sklearn.metrics import accuracy_score, f1_score

mlflow.set_experiment("/Shared/experiments/churn_model")

with mlflow.start_run(run_name="rf_baseline"):
    n_estimators = 200
    max_depth = 8

    mlflow.log_param("n_estimators", n_estimators)
    mlflow.log_param("max_depth", max_depth)

    model = RandomForestClassifier(n_estimators=n_estimators, max_depth=max_depth)
    model.fit(X_train, y_train)
    preds = model.predict(X_test)

    mlflow.log_metric("accuracy", accuracy_score(y_test, preds))
    mlflow.log_metric("f1", f1_score(y_test, preds))  # F1: a blended precision/recall score, 0-to-1, higher is better

    # MLflow 3: the model has a name, and the input example gives it a
    # signature, which Unity Catalog requires.
    model_info = mlflow.sklearn.log_model(
        sk_model=model,
        name="churn_model",
        input_example=X_train.head(5),
    )
