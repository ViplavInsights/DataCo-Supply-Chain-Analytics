# Data Cleaning and Preparation

## 1. Objective

Prepare the raw DataCo supply chain dataset for
PostgreSQL analysis and Power BI reporting.

The preparation process focuses on data consistency,
relevant column selection, appropriate data types
and reliable business calculations.

## 2. Tools Used

- Microsoft Excel
- Power Query Editor
- Power Query M Language
- PostgreSQL for subsequent validation

## 3. Source Dataset

Original file: DataCoSupplyChainDataset.csv

Cleaned file: dataco_supply_chain_cleaned.csv

## 4. Data Preparation Process

### Step 1 — Data Import

The original CSV dataset was imported into
Excel Power Query for transformation.

### Step 2 — Data Profiling

The dataset was reviewed for:

- Missing values
- Data type inconsistencies
- Column quality
- Column relevance
- Potential data errors

### Step 3 — Column Selection

Columns required for the analytical objectives
were retained.

The cleaned dataset contains 28 columns covering:

- Order information
- Customer segmentation
- Product information
- Geographical information
- Shipping performance
- Financial performance

Unnecessary personal and descriptive fields
were excluded.

### Step 4 — Column Standardisation

Column names were standardised using lowercase
letters and underscores to support consistent
SQL development.

Examples include:

| Original Column | Standardised Column |
|---|---|
| Order Id | order_id |
| Order Item Id | order_item_id |
| Customer Id | customer_id |
| Category Name | category_name |
| Product Name | product_name |
| Delivery Status | delivery_status |
| Shipping Mode | shipping_mode |

### Step 5 — Data Type Review

Appropriate data types were assigned according
to the analytical purpose of each field.

| Data Category | Data Type |
|---|---|
| Identifiers | Whole Number |
| Quantity | Whole Number |
| Shipping Days | Whole Number |
| Sales and Profit | Decimal Number |
| Discount Rate | Decimal Number |
| Order and Shipping Dates | Date/Time |
| Categories and Regions | Text |

### Step 6 — Shipping Variance

Shipping variance represents the difference
between actual and scheduled shipping duration.

Shipping Variance =
Actual Shipping Days - Scheduled Shipping Days

Positive values indicate delays.

Negative values indicate earlier shipping.

Non-applicable values are retained as NULL
where appropriate.

### Step 7 — Missing Value Treatment

Missing values were reviewed according to
their business meaning.

Non-applicable shipping variance values were
preserved rather than automatically replaced
with zero.

This prevents unavailable shipping information
from being interpreted as on-time shipping.

### Step 8 — Dataset Export

The prepared dataset was exported in CSV format
for PostgreSQL analysis.

Output file:

dataco_supply_chain_cleaned.csv

### Step 9 — PostgreSQL Validation

Additional checks were performed after importing
the cleaned dataset into PostgreSQL.

These included record counts, order counts,
duplicate checks, missing values and business
metric validation.

## 5. Final Dataset

| Attribute | Details |
|---|---|
| Output format | CSV |
| Final columns | 28 |
| Data grain | Order item |
| Database | PostgreSQL |
| Source table | supply_chain_orders |

## 6. Supporting Files

- Power_Query_M_Code.pq
- 01_Dataset/Data_Dictionary.md
- 03_SQL/02_Data_Validation.sql

## 7. Analytical Workflow

Raw CSV → Excel Power Query → Cleaned CSV →
PostgreSQL → Power BI
