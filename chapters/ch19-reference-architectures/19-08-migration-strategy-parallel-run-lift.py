# The Data Architect's Guide to Databricks | Chapter 19: Reference Architectures and Case Studies | Migration case study: legacy warehouse to Lakehouse › Migration strategy: parallel run, not lift-and-shift | Listing 19.8

# Simplified reconciliation check run nightly during parallel-run period
from pyspark.sql.functions import sum as _sum, col, coalesce, lit, when

legacy_totals = (
    spark.read.jdbc(url=legacy_jdbc_url, table="legacy_revenue_summary")
    .groupBy("region", "product_line")
    .agg(_sum("revenue").alias("legacy_revenue"))
)

lakehouse_totals = (
    spark.table("finance_domain.gold.revenue_recognized")
    .groupBy("region", "product_line")
    .agg(_sum("revenue").alias("lakehouse_revenue"))
)

# A full outer join will produce a null on one side whenever a region/product_line
# pair exists in only one system — coalesce to zero so those rows are treated as
# real discrepancies (a missing side is a mismatch, not something to skip).
diff = (
    legacy_totals.join(lakehouse_totals, ["region", "product_line"], "full_outer")
    .withColumn("legacy_revenue", coalesce(col("legacy_revenue"), lit(0.0)))
    .withColumn("lakehouse_revenue", coalesce(col("lakehouse_revenue"), lit(0.0)))
    .withColumn(
        "variance_pct",
        when(col("legacy_revenue") == 0, lit(None))
        .otherwise((col("legacy_revenue") - col("lakehouse_revenue")) / col("legacy_revenue")),
    )
)

# Treat a zero-or-null variance_pct (legacy_revenue was zero) as material whenever
# the Lakehouse side isn't also zero, so a divide-by-zero can't silently pass.
material_diffs = diff.filter(
    "(variance_pct IS NOT NULL AND abs(variance_pct) > 0.001) "
    "OR (legacy_revenue = 0 AND lakehouse_revenue != 0)"
)
if material_diffs.count() > 0:
    raise ValueError("Reconciliation variance exceeds tolerance — investigate before cutover")
