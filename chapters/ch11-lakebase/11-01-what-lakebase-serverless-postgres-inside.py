# The Data Architect's Guide to Databricks | Chapter 11: Lakebase: Operational Data for the Lakehouse | What Lakebase is: serverless Postgres inside the platform | Listing 11.1

import psycopg
from databricks.sdk import WorkspaceClient

w = WorkspaceClient()

# Sign in with a short-lived OAuth token, not a stored password.
# Tokens expire after about an hour, so a connection pool must refresh them.
token = w.postgres.generate_database_credential(
    endpoint="projects/orders-app/branches/production/endpoints/primary"
).token

with psycopg.connect(
    host="<lakebase-endpoint-host>",
    dbname="orders_db",
    user="<service-principal-client-id>",
    password=token,
    sslmode="require",
) as conn:
    conn.execute(
        "UPDATE orders SET status = %s, updated_at = now() WHERE order_id = %s",
        ("shipped", 48213),
    )
