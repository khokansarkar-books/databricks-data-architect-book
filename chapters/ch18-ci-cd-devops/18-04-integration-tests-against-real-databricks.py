# The Data Architect's Guide to Databricks | Chapter 18: CI/CD and DevOps for the Data Platform | Testing strategies for notebooks and pipelines › Integration tests against real Databricks compute | Listing 18.4

# tests/integration/test_pipeline_end_to_end.py
def test_bronze_to_silver_pipeline(spark, test_catalog, test_schema):
    spark.sql(f"""
        CREATE TABLE {test_catalog}.{test_schema}.bronze_orders
        USING DELTA AS
        SELECT * FROM VALUES
            ('o1', '2026-01-01T10:00:00', '19.99')
        AS t(order_id, order_ts, amount)
    """)
    run_silver_transform(test_catalog, test_schema)
    result = spark.table(f"{test_catalog}.{test_schema}.silver_orders")
    assert result.count() == 1
