# KPI Validation and Reconciliation

## Objective

Establish consistent business calculations across
Excel Power Query, PostgreSQL and Power BI.

## 1. Reference Dataset

| Attribute | Value |
|---|---|
| Source | DataCo Supply Chain Dataset |
| Cleaned Columns | 28 |
| Order Item Records | 180,519 |
| Unique Orders | 65,752 |
| Unique Customers | 20,652 |
| Reporting Period | January 2015 – January 2018 |

## 2. Reference KPI Values

The following values were independently calculated
from the cleaned transaction dataset.

| KPI | Expected Value |
|---|---:|
| Order Item Records | 180,519 |
| Total Orders | 65,752 |
| Total Quantity | 384,079 |
| Recorded Net Sales | 33,054,402.38 |
| Total Profit | 3,966,902.97 |
| Profit Margin | 12.00% |
| Average Order Value | 502.71 |
| Eligible Orders | 62,897 |
| Canceled Orders | 2,855 |
| Late Orders | 36,048 |
| Shipping On Time | 11,722 |
| Advance Shipping | 15,127 |
| On-Time or Early Orders | 26,849 |
| Late Delivery Rate | 57.31% |
| Total Customers | 20,652 |
| Repeat Customers | 11,768 |
| Repeat Customer Rate | 56.98% |
| Loss-Making Orders | 13,909 |
| Loss-Making Order Rate | 21.15% |

## 3. Validation Methodology

### Order-Level Validation

Count distinct order IDs to prevent duplicate
counting across individual order items.

### Financial Reconciliation

Compare recorded net sales and total profit
across the following sources:

- Source order item table
- Order-level view
- Monthly KPI view
- Regional KPI view
- Category KPI view
- Power BI financial measures

### Delivery Reconciliation

Total Orders = Eligible Orders + Canceled Orders

65,752 = 62,897 + 2,855

Eligible Orders = Late Orders + On-Time or Early Orders

62,897 = 36,048 + 26,849

On-Time or Early Orders =
Shipping On Time + Advance Shipping

26,849 = 11,722 + 15,127

### Customer Reconciliation

Total Customers =
Repeat Customers + Single-Order Customers

20,652 = 11,768 + 8,884

## 4. Data Quality Checks

| Validation Area | Expected Condition |
|---|---|
| Order Item ID | Unique |
| Order Count | Distinct order IDs |
| Shipping Variance | 7,754 expected empty item records |
| Canceled Shipments | Excluded from eligible delivery KPIs |
| Financial Measures | Consistent across aggregation levels |
| Date Sorting | Chronological |
| Filter Reset | Restores baseline KPIs |

## 5. Validation Procedure

1. Clear all Power BI slicers and report filters.
2. Execute the corresponding PostgreSQL query.
3. Compare SQL results with the reference values.
4. Compare Power BI measures with the same values.
5. Investigate discrepancies in calculation logic.
6. Document and resolve differences before publication.

## 6. Rounding and Precision

Financial values are displayed to two decimal places.

Percentage values are displayed to two decimal places.

Reconciliation should use unrounded values before
applying display formatting.

## 7. Reporting Considerations

Financial reporting includes all recorded statuses
unless a specific business filter is applied.

Delivery performance excludes canceled shipments.

Order-level KPIs are calculated using unique orders.

Regional delivery risk comparisons apply a minimum
threshold of 500 eligible orders where specified.
