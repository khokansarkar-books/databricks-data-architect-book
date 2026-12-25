-- The Data Architect's Guide to Databricks | Chapter 9: Data Modeling for the Lakehouse | Wide/denormalized modeling for BI performance | Listing 9.8

SELECT order_id, order_amount, customer.segment, product.category
FROM gold.orders_wide_nested
WHERE customer.region = 'EMEA';
