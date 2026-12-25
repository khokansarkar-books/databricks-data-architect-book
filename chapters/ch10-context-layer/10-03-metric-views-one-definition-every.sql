-- The Data Architect's Guide to Databricks | Chapter 10: The Context Layer: Metric Views and Unity Ontology | Metric views: one definition for every number | Listing 10.3

CREATE OR REPLACE VIEW gold.orders_metrics
WITH METRICS
LANGUAGE YAML
AS $$
version: 1.1
source: gold.fact_orders

joins:
  - name: customer
    source: gold.dim_customer
    on: source.customer_sk = customer.customer_sk

fields:
  - name: customer_region
    expr: customer.region
    display_name: Customer region
    synonyms: ['market', 'territory']
  - name: order_date
    expr: date(source.order_timestamp)

measures:
  - name: total_revenue
    expr: SUM(source.order_amount)
    comment: Order value before refunds, in US dollars
    synonyms: ['sales', 'turnover']
  - name: order_count
    expr: COUNT(DISTINCT source.order_sk)
  - name: average_order_value
    expr: MEASURE(total_revenue) / MEASURE(order_count)
$$;
