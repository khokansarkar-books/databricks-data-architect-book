# The Data Architect's Guide to Databricks | Chapter 19: Reference Architectures and Case Studies | Streaming IoT and manufacturing architecture › Architecture overview | Listing 19.6

from pyspark import pipelines as dp
from pyspark.sql.functions import window, avg, stddev, col

@dp.table
def silver_telemetry_windowed():
    return (
        spark.readStream.table("silver_telemetry_enriched")
        .withWatermark("event_ts", "10 minutes")
        .groupBy(
            window(col("event_ts"), "5 minutes"),
            "equipment_id",
        )
        .agg(
            avg("vibration_reading").alias("avg_vibration"),
            stddev("vibration_reading").alias("stddev_vibration"),
            avg("temperature_c").alias("avg_temp"),
        )
    )
