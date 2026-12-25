-- The Data Architect's Guide to Databricks | Chapter 11: Lakebase: Operational Data for the Lakehouse | What Lakebase is: serverless Postgres inside the platform | Listing 11.2

CREATE TABLE customers (
    customer_id   BIGINT PRIMARY KEY,
    email         TEXT UNIQUE NOT NULL,
    full_name     TEXT,
    created_at    TIMESTAMP DEFAULT now()
);

CREATE TABLE orders (
    order_id      BIGINT PRIMARY KEY,
    customer_id   BIGINT REFERENCES customers(customer_id),
    status        TEXT NOT NULL,
    total_amount  NUMERIC(12,2),
    updated_at    TIMESTAMP DEFAULT now()
);

CREATE INDEX idx_orders_customer_id ON orders (customer_id);
