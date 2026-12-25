# The Data Architect's Guide to Databricks | Chapter 16: Agents, Genie and Databricks Apps | Databricks Apps: putting data and agents in front of people | Listing 16.4

# app.py: show each user only what Unity Catalog lets them see
import os
import streamlit as st
from databricks import sql
from databricks.sdk.core import Config

cfg = Config()
user_token = st.context.headers.get("x-forwarded-access-token")

with sql.connect(
    server_hostname=cfg.host.replace("https://", ""),
    http_path=f"/sql/1.0/warehouses/{os.environ['WAREHOUSE_ID']}",
    access_token=user_token,       # the signed-in user, not the app
) as conn, conn.cursor() as cur:
    cur.execute("""
        SELECT customer_region, MEASURE(total_revenue) AS revenue
        FROM gold.orders_metrics
        GROUP BY customer_region
    """)
    st.bar_chart(cur.fetchall_arrow().to_pandas(), x="customer_region", y="revenue")
