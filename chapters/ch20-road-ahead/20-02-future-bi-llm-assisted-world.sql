-- The Data Architect's Guide to Databricks | Chapter 20: The Road Ahead: Future Trends in Lakehouse Architecture | The future of BI in an LLM-assisted world | Listing 20.2

-- A governed metric view that an AI interface can be pointed at
CREATE OR REPLACE VIEW main.finance.metrics_net_revenue
WITH METRICS
LANGUAGE YAML
AS $$
version: 1.1
source: main.finance.orders_fact

fields:
  - name: order_date
    expr: order_date
  - name: region
    expr: region

measures:
  - name: net_revenue
    expr: SUM(gross_amount - refund_amount - discount_amount)
    comment: Revenue after refunds and discounts
    synonyms: ['net sales']
$$;
