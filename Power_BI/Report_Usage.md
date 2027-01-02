# Power BI Report Guide

## Project Overview

The Power BI report provides an interactive
analysis of sales, profitability, supply chain
performance and customer purchasing behaviour.

## Dashboard Pages

### Page 1 — Executive Overview

Provides an overview of business performance
through key financial and operational indicators.

Key analysis:

- Recorded Net Sales
- Total Profit
- Total Orders
- Profit Margin
- Average Order Value
- Total Quantity
- Monthly Performance Trends
- Market and Regional Performance
- Product Category Performance

### Page 2 — Supply Chain and Delivery

Evaluates shipping efficiency and identifies
areas of operational risk.

Key analysis:

- Eligible Orders
- Late Deliveries
- Delivery Status Distribution
- Shipping Mode Performance
- Shipping Variance
- Regional Delivery Risk

### Page 3 — Product and Profitability Analysis

Examines profitability and customer-related
business performance.

Key analysis:

- Product Performance
- Category Profitability
- Customer Segmentation
- Purchasing Behaviour
- Profitability Indicators

## Interactive Features

The report supports interactive filtering using:

- Customer Segment
- Region
- Market
- Order Year

Users can select individual visuals to explore
related business performance across the dashboard.

## Reset Filters

Use the Reset Filters button to restore
the default dashboard view where available.

## Recommended Analysis Sequence

1. Review overall financial performance.
2. Identify changes in monthly sales.
3. Compare market and regional performance.
4. Investigate late delivery patterns.
5. Review shipping mode efficiency.
6. Examine profitability and customer behaviour.
7. Identify areas requiring further investigation.

## Data Refresh

The report was developed using a PostgreSQL
data source.

Refreshing the original report requires access
to a compatible PostgreSQL database and the
required source tables.

Local database connection settings must be
configured separately.

## Data Limitations

- The dataset represents historical transactions.
- Financial measures reflect recorded dataset values.
- Shipping status is used as recorded in the source.
- Observed relationships do not establish causation.
- January 2018 is the only available month of 2018.
