# Active customer

Domain:   Sales
Owner:    Head of Customer Analytics
Reviewed: December 2026

## Definition
A customer with at least one paid order in the last 90 days, counted from
the end of the reporting period.

## Not included
- Customers whose only orders were cancelled or fully refunded
- Employee and test accounts (is_internal = true)

## Where to find it
- Measure: gold.customer_metrics, active_customers
- Table:   gold.dim_customer (current rows only)

## Common mistakes
Marketing counts anyone who opened an email as "engaged". That is a
different measure. Do not use it for revenue per customer.
