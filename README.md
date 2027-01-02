# DataCo Supply Chain, Delivery & Profitability Analytics

An end-to-end data analytics project focused on evaluating business performance, shipping efficiency, customer purchasing behaviour, product profitability and operational risk using Excel, PostgreSQL and Power BI.

---
## Interactive Power BI Dashboard

[![View Interactive Dashboard](https://app.powerbi.com/view?r=eyJrIjoiMzBlN2YwMDUtOTVkMC00YWU0LWJjMTEtMmJhNGU3NWQwYTU5IiwidCI6ImY5MmNiY2RkLWJhMjYtNDdlNC1iMDc0LWNhNGQ4OGIwYjMxYyJ9)

Explore the interactive three-page Power BI report featuring
dynamic KPI calculations, geographical analysis, shipping
performance and profitability insights.

### Dashboard Pages

- Executive Overview & Business Performance
- Supply Chain & Delivery Performance
- Product, Customer & Profitability Analytics

**Features:** Interactive slicers, dynamic KPIs, cross-filtering,
conditional formatting and regional risk benchmarking.

No Power BI installation or Microsoft sign-in is required.

---

## 1. Project Overview

This project analyzes supply chain transaction data to identify operational inefficiencies, evaluate financial performance and uncover opportunities for improving delivery reliability and profitability.

The analysis covers 180,519 order-item records representing 65,752 unique orders and 20,652 customers across multiple international markets.

The project follows an end-to-end analytics workflow, from raw data preparation and database development to interactive dashboard creation and business recommendations.

### Project Summary

| Parameter | Details |
|---|---|
| Industry | Supply Chain and E-Commerce |
| Dataset | DataCo Smart Supply Chain |
| Analysis Period | January 2015 – January 2018 |
| Order Item Records | 180,519 |
| Unique Orders | 65,752 |
| Unique Customers | 20,652 |
| Markets | 5 |
| Products | 118 |
| Dashboard Pages | 3 |
| Database | PostgreSQL |
| Visualization Tool | Power BI |

---

## 2. Business Problem

Supply chain businesses need to balance sales growth, customer satisfaction, delivery commitments and profitability.

High sales volumes can coexist with frequent delivery delays, loss-making transactions and inefficient discount strategies.

This project investigates these relationships to support data-driven operational and commercial decisions.

---

## 3. Business Questions

The analysis addresses six key business questions.

1. How is the business performing in terms of sales, profit, order volume and profitability?

2. Which markets, regions and product categories contribute the most to business performance?

3. How efficiently are orders shipped against their scheduled shipping timelines?

4. Which shipping modes and geographical regions require operational attention?

5. How do customer purchasing behaviour, discounts and product performance relate to profitability?

6. Which regions experience both above-average delivery delays and below-average profitability?

---

## 4. Tools and Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Initial data inspection and validation |
| Power Query | Data cleaning and transformation |
| PostgreSQL | Database management and business analysis |
| SQL | Aggregation, CTEs, views and KPI calculations |
| Power BI | Data modelling and interactive dashboards |
| DAX | Dynamic measures and performance analysis |
| GitHub | Project documentation and version control |

---

## 5. Project Workflow

Raw Dataset
→ Data Understanding
→ Data Cleaning
→ Data Validation
→ PostgreSQL Database
→ SQL Business Analysis
→ Power BI Data Modelling
→ DAX Measures
→ Interactive Dashboards
→ Business Insights and Recommendations

---

## 6. Dataset Information

The project uses the DataCo Smart Supply Chain dataset.

The dataset contains information related to:

- Customer transactions
- Order details
- Product categories
- Geographical markets
- Shipping methods
- Delivery performance
- Sales and discounts
- Order-item profitability

### Data Granularity

Each row represents an individual order item.

An order may contain multiple order items. Therefore, distinct order counts and order-level aggregation are used wherever necessary to prevent double counting.

### Dataset Reference

[DataCo Smart Supply Chain Dataset – Mendeley Data](https://data.mendeley.com/datasets/8gx2fvg2k6/5)

---

## 7. Data Cleaning and Preparation

Data preparation was performed using Microsoft Excel and Power Query.

Key preparation activities included:

- Selecting business-relevant columns.
- Removing unnecessary and sensitive customer information.
- Standardizing column names.
- Assigning appropriate data types.
- Validating order-item identifiers.
- Investigating missing values.
- Validating financial calculations.
- Creating shipping variance metrics.
- Preparing the cleaned dataset for PostgreSQL import.

### Final Cleaned Dataset

| Metric | Value |
|---|---:|
| Total Rows | 180,519 |
| Selected Columns | 28 |
| Unique Orders | 65,752 |
| Unique Customers | 20,652 |
| Unique Products | 118 |


---

## 8. PostgreSQL Analysis

The cleaned dataset was imported into PostgreSQL for structured business analysis and KPI validation.

### Database Details

| Component | Name |
|---|---|
| Database | dataco_supply_chain_db |
| Main Table | supply_chain_orders |
| Analytics Schema | dataco_analytics |

### SQL Concepts Used

- Data Definition Language (DDL)
- Aggregate Functions
- GROUP BY and HAVING
- CASE WHEN
- Common Table Expressions (CTEs)
- Conditional Aggregation
- COUNT DISTINCT
- Date and Time Functions
- NULLIF
- FILTER
- CROSS JOIN
- SQL Views
- Data Quality Validation

### Analytical Views

| View | Purpose |
|---|---|
| v_order_level | Order-level aggregation |
| v_monthly_kpis | Monthly business performance |
| v_category_kpis | Product category performance |
| v_region_kpis | Regional business performance |


---

## 9. Power BI Data Model

A star schema was implemented to support consistent KPI calculations and interactive filtering across multiple business dimensions.

### Fact Table

- FactOrderItem

### Dimension Tables

- DimCustomer
- DimProduct
- DimGeography
- DimShipping
- DimOrderStatus
- DimDate

### Data Modelling Features

- One-to-many relationships
- Dimension-to-fact filtering
- Dedicated date dimension
- Active and inactive date relationships
- Dedicated measures table
- Calculated columns
- Dynamic DAX measures

### Star Schema

---

## 10. Key Performance Indicators

### Financial and Business Performance

| KPI | Value |
|---|---:|
| Recorded Net Sales | 33.05M |
| Total Profit | 3.97M |
| Total Orders | 65,752 |
| Profit Margin | 12.00% |
| Average Order Value | 502.71 |
| Total Quantity | 384,079 |

### Supply Chain Performance

| KPI | Value |
|---|---:|
| Eligible Orders | 62,897 |
| Late Orders | 36,048 |
| Late Delivery Rate | 57.31% |
| Average Shipping Days | 3.50 |
| Average Shipping Variance | +0.57 Days |
| Shipping Cancellation Rate | 4.34% |

### Customer and Profitability Performance

| KPI | Value |
|---|---:|
| Total Customers | 20,652 |
| Repeat Customer Rate | 56.98% |
| Loss-Making Orders | 13,909 |
| Loss Order Rate | 21.15% |
| Weighted Discount Rate | 10.14% |
| Profit Margin | 12.00% |

---

## 11. Power BI Dashboard

The Power BI report consists of three interactive dashboard pages designed to address different business requirements.

### Page 1 – Executive Overview & Business Performance


#### Objective

Provide a consolidated view of financial and commercial business performance.

#### Key Visualizations

- Monthly recorded sales and profit margin trends
- Sales by market
- Top five regions by sales
- Top five product categories by sales
- Month-over-month sales growth

#### Key Findings

- Recorded net sales reached 33.05M.
- Total recorded profit reached 3.97M.
- Europe generated the highest sales at approximately 9.77M.
- Western Europe was the leading sales region.
- Fishing was the highest revenue-generating category.

---

### Page 2 – Supply Chain & Delivery Performance

#### Objective

Evaluate shipping efficiency, schedule adherence and regional operational risk.

#### Key Visualizations

- Delivery status distribution
- Late delivery rate by shipping mode
- Top five regions by late order volume
- Regional operational and profitability risk matrix

#### Shipping Mode Performance

| Shipping Mode | Eligible Orders | Late Delivery Rate |
|---|---:|---:|
| First Class | 9,602 | 100.00% |
| Second Class | 12,256 | 79.99% |
| Same Day | 3,407 | 48.37% |
| Standard Class | 37,632 | 39.85% |

#### Key Findings

- 57.31% of eligible orders experienced late delivery.
- Average actual shipping exceeded scheduled shipping by 0.57 days.
- First Class recorded the highest late delivery rate.
- Standard Class contributed 14,995 late orders.
- Western Europe recorded the highest regional late-order volume.

---

### Page 3 – Product, Customer & Profitability Analytics

#### Objective

Evaluate customer purchasing patterns, discount effectiveness and product-level profitability.

#### Key Visualizations

- Top five categories by profit
- Discount versus profitability analysis
- Profit by customer segment
- Products with the highest negative-profit item volume

#### Key Findings

- 56.98% of customers placed multiple orders.
- 21.15% of orders generated negative profit.
- Fishing generated approximately 756K in profit.
- The Consumer segment generated approximately 2.07M in profit.
- Undiscounted transactions recorded a profit margin of 13.09%.

---

## 12. Regional Operational and Profitability Risk

A regional risk screening methodology was developed to identify regions experiencing simultaneous operational and financial challenges.

### Screening Criteria

A region qualifies when all three conditions are satisfied.

- Eligible orders are greater than or equal to 500.
- Regional late delivery rate exceeds the overall late delivery benchmark.
- Regional eligible profit margin falls below the overall eligible profit margin benchmark.

### Overall Benchmarks

| Benchmark | Value |
|---|---:|
| Late Delivery Rate | 57.31% |
| Eligible Profit Margin | 12.03% |
| Minimum Eligible Orders | 500 |

### Identified Priority Regions

| Region | Eligible Orders | Late Orders | Late Rate | Eligible Profit Margin |
|---|---:|---:|---:|---:|
| Western Europe | 9,563 | 5,585 | 58.40% | 12.01% |
| South Asia | 3,219 | 1,865 | 57.94% | 11.78% |
| Eastern Asia | 3,171 | 1,818 | 57.33% | 11.05% |
| West Asia | 1,935 | 1,132 | 58.50% | 11.44% |
| Eastern Europe | 1,246 | 723 | 58.03% | 11.44% |
| Central Africa | 533 | 320 | 60.04% | 11.49% |

These six regions collectively accounted for 11,443 late orders across 19,667 eligible orders.

The 500-order threshold was introduced to reduce the influence of regions with relatively small order volumes.

---

## 13. Key Business Insights

### 1. Revenue Concentration

Europe and LATAM collectively generated approximately 19.01M in recorded net sales, representing around 57.5% of total recorded sales.

### 2. Delivery Reliability

More than half of eligible orders exceeded their scheduled shipping timelines, indicating a need to investigate scheduling and fulfillment processes.

### 3. Shipping Mode Efficiency

First Class experienced a 100% late delivery rate, while Standard Class contributed approximately 41.6% of all late orders.

Every eligible First Class order exceeded its scheduled shipping duration by exactly one day, suggesting that shipping rules and source-data definitions should be investigated.

### 4. Customer Purchasing Behaviour

11,768 customers placed multiple orders and generated approximately 92.41% of recorded net sales, including their first purchases.

### 5. Profitability Risk

13,909 orders generated negative profit despite an overall business profit margin of 12%.

### 6. Discount Effectiveness

Profit margins varied across discount bands. The relationship between discount depth and profitability was uneven, indicating the need for more detailed product-level analysis.

---

## 14. Business Recommendations

| Business Area | Recommendation |
|---|---|
| Shipping Efficiency | Review shipping commitments and scheduling accuracy. |
| First Class Shipping | Investigate the consistent one-day shipping delay. |
| Standard Class Shipping | Prioritize high-volume routes contributing to late orders. |
| Regional Operations | Investigate the six identified operational risk regions. |
| Customer Retention | Develop targeted second-purchase campaigns. |
| Product Profitability | Review negative-profit transactions and product-level costs. |
| Discount Strategy | Evaluate discount effectiveness within comparable product groups. |
| Performance Monitoring | Track delivery, cancellation and profitability KPIs regularly. |

---

## 15. KPI Calculation Methodology

| KPI | Calculation |
|---|---|
| Total Orders | Distinct Order IDs |
| Recorded Net Sales | Sum of Net Sales |
| Total Profit | Sum of Order Item Profit |
| Profit Margin | Total Profit / Recorded Net Sales |
| Average Order Value | Recorded Net Sales / Total Orders |
| Eligible Orders | Orders excluding canceled shipments |
| Late Delivery Rate | Late Orders / Eligible Orders |
| Shipping Variance | Actual Shipping Days − Scheduled Shipping Days |
| Repeat Customer Rate | Repeat Customers / Total Customers |
| Loss Order Rate | Loss-Making Orders / Total Orders |
| Weighted Discount Rate | Total Discount / Gross Sales |

Order-level calculations were used to prevent multiple order items from disproportionately influencing delivery metrics.

---

## 16. Project Repository Structure

```text
DataCo-Supply-Chain-Analytics/
│
├── 01_Dataset/
├── 02_Data_Cleaning/
├── 03_SQL/
├── 04_Power_BI/
├── 05_Dashboard_Screenshots/
├── 06_Business_Insights/
├── README.md

```

---

## 17. Analytical Assumptions and Limitations

- Recorded sales and profit include all recorded transactions unless an eligible-order filter is explicitly applied.
- Canceled shipments are excluded from delivery performance calculations.
- Monetary values are presented in source currency units.
- The dataset contains only January data for 2018.
- Shipping timelines do not independently establish actual customer doorstep delivery times.
- Repeat customer rate is calculated within the selected reporting period.
- Regional risk thresholds represent analytical screening criteria.
- Observed relationships between discounts, delivery performance and profitability do not establish causation.
- Business recommendations represent proposed actions and have not been implemented or measured in a live business environment.

---

## 18. Skills Demonstrated

- Data Cleaning and Transformation
- Exploratory Data Analysis
- SQL Business Analysis
- Relational Database Management
- Data Quality Validation
- Star Schema Modelling
- DAX Measure Development
- Time Intelligence
- KPI Development
- Interactive Dashboard Design
- Customer Behaviour Analysis
- Supply Chain Analytics
- Profitability Analysis
- Business Problem Solving
- Data Storytelling

---

## 19. About the Author

**Viplav Khaire**

Aspiring Data Analyst | SQL | Power BI | Excel | Python

Interested in transforming business data into actionable insights through structured analysis, data visualization and evidence-based decision-making.

---

**Tools Used:** Microsoft Excel | Power Query | PostgreSQL | Power BI | DAX
