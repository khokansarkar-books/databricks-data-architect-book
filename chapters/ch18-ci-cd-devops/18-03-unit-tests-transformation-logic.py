# The Data Architect's Guide to Databricks | Chapter 18: CI/CD and DevOps for the Data Platform | Testing strategies for notebooks and pipelines › Unit tests for transformation logic | Listing 18.3

# tests/unit/test_silver_orders.py
import pytest
from pyspark.sql import SparkSession
from src.transforms.silver_orders import dedupe_and_cast

@pytest.fixture(scope="session")
def spark():
    return SparkSession.builder.master("local[2]").getOrCreate()

def test_dedupe_and_cast_removes_duplicate_orders(spark):
    input_df = spark.createDataFrame(
        [("o1", "2026-01-01T10:00:00", "19.99"),
         ("o1", "2026-01-01T10:00:00", "19.99"),
         ("o2", "2026-01-01T11:00:00", "5.00")],
        ["order_id", "order_ts", "amount"],
    )
    result = dedupe_and_cast(input_df)
    assert result.count() == 2
