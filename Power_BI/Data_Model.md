# Power BI Data Model

## Project

DataCo Supply Chain, Delivery & Profitability Analytics

## 1. Model Overview

The Power BI analytical model follows a star schema
approach to support business reporting, interactive
filtering and consistent KPI calculations.

The model consists of a central transaction-level fact
table connected to dimension tables.

## 2. Data Source

| Attribute | Description |
|---|---|
| Database | PostgreSQL |
| Database Name | dataco_supply_chain_db |
| Source Table | public.supply_chain_orders |
| Data Grain | One row per order item |
| Total Order Items | 180,519 |
| Unique Orders | 65,752 |
| Unique Customers | 20,652 |
| Analysis Period | January 2015 – January 2018 |

## 3. Fact Table

### FactOrderItem

The central fact table contains transaction-level
information used for financial, operational and
customer analysis.

Key fields include:

- order_item_id
- order_id
- customer_id
- product_id
- order_date
- quantity
- gross_sales
- discount_amount
- net_sales
- order_item_profit
- delivery_status
- shipping_variance_days

## 4. Dimension Tables

### DimCustomer

Contains customer-level attributes used for
customer segmentation and purchasing analysis.

Key fields:

- customer_id
- customer_segment

### DimProduct

Contains product-related attributes used for
product and category performance analysis.

Key fields:

- product_id
- product_name
- category_name
- department_name

### DimDate

Provides a calendar structure for time-based
reporting and trend analysis.

Supports:

- Year
- Month
- Month Number
- Year Month
- Month Start
- Monthly Sales Trends
- Month-over-Month Growth

## 5. Core Relationships

| Dimension Table | Fact Table | Relationship |
|---|---|---|
| DimCustomer | FactOrderItem | One-to-Many |
| DimProduct | FactOrderItem | One-to-Many |
| DimDate | FactOrderItem | One-to-Many |

Dimension tables provide filtering context to
the central fact table.

## 6. Analytical Design

The model supports:

- Executive performance reporting
- Sales and profitability analysis
- Delivery performance monitoring
- Product and category analysis
- Customer segmentation
- Time-based performance analysis
- Geographical performance comparisons

## 7. Business Rules

### Order Counting

Distinct order IDs are used to calculate total
orders because an order may contain multiple items.

### Delivery Performance

Orders with a delivery status of Shipping canceled
are excluded from eligible delivery calculations.

### Financial Reporting

Recorded net sales and profit include all recorded
order statuses unless an explicit filter is applied.

### Regional Analysis

A minimum threshold of 500 eligible orders is used
for selected regional delivery-risk comparisons.

## 8. Model Validation

Validation activities include:

- Customer filter testing
- Product filter testing
- Date relationship testing
- Chronological month sorting
- Slicer interaction testing
- KPI comparison with PostgreSQL results
- Verification of unfiltered report totals

## 9. Data Model Screenshot

![Star Schema](../05_Dashboard_Screenshots/04_Star_Schema.png)
