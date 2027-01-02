# DAX Measures

## Project

DataCo Supply Chain, Delivery & Profitability Analytics

## Overview

The following DAX measures support financial,
operational and customer performance reporting.

# 1. Financial Performance

## 1.1 Total Orders

Counts unique customer orders.

```DAX

Total Orders =

DISTINCTCOUNT(FactOrderItem\[order\_id])

```

## 1.2 Recorded Net Sales

Calculates recorded sales after discounts.

```DAX

Recorded Net Sales =

SUM(FactOrderItem\[net\_sales])

```

## 1.3 Total Profit

Calculates total recorded profit.

```DAX

Total Profit =

SUM(FactOrderItem\[order\_item\_profit])

```

## 1.4 Profit Margin %

Calculates profit as a proportion of net sales.

```DAX

Profit Margin % =

DIVIDE(

&#x20;   \[Total Profit],

&#x20;   \[Recorded Net Sales]

)

```

## 1.5 Average Order Value

Calculates average recorded net sales per order.

```DAX

AOV =

DIVIDE(

&#x20;   \[Recorded Net Sales],

&#x20;   \[Total Orders]

)

```

## 1.6 Total Quantity

Calculates total units ordered.

```DAX

Total Quantity =

SUM(FactOrderItem\[quantity])

```

# 2. Delivery Performance

## 2.1 Eligible Orders

Excludes canceled shipments from delivery analysis.

```DAX

Eligible Orders =

CALCULATE(

&#x20;   \[Total Orders],

&#x20;   KEEPFILTERS(

&#x20;       FactOrderItem\[delivery\_status]

&#x20;           <> "Shipping canceled"

&#x20;   )

)

```

## 2.2 Late Orders

Counts orders recorded as late deliveries.

```DAX

Late Orders =

CALCULATE(

&#x20;   \[Total Orders],

&#x20;   KEEPFILTERS(

&#x20;       FactOrderItem\[delivery\_status]

&#x20;           = "Late delivery"

&#x20;   )

)

```

## 2.3 Late Delivery Rate %

Calculates the proportion of eligible orders
recorded as late.

```DAX

Late Delivery Rate % =

DIVIDE(

&#x20;   \[Late Orders],

&#x20;   \[Eligible Orders]

)

```

## 2.4 Canceled Orders

Counts orders with canceled shipping status.

```DAX

Canceled Orders =

CALCULATE(

&#x20;   \[Total Orders],

&#x20;   KEEPFILTERS(

&#x20;       FactOrderItem\[delivery\_status]

&#x20;           = "Shipping canceled"

&#x20;   )

)

```

## 2.5 On-Time or Early Orders

Counts orders shipped on time or ahead
of schedule.

```DAX

On-Time or Early Orders =

CALCULATE(

&#x20;   \[Total Orders],

&#x20;   KEEPFILTERS(

&#x20;       FactOrderItem\[delivery\_status]

&#x20;           IN {

&#x20;               "Shipping on time",

&#x20;               "Advance shipping"

&#x20;           }

&#x20;   )

)

```

## 2.6 Average Shipping Variance

Calculates average shipping variance at
the order level.

```DAX

Average Shipping Variance =

AVERAGEX(

&#x20;   VALUES(FactOrderItem\[order\_id]),

&#x20;   CALCULATE(

&#x20;       MAX(FactOrderItem\[shipping\_variance\_days])

&#x20;   )

)

```

# 3. Customer Performance

## 3.1 Total Customers

Counts unique customers.

```DAX

Total Customers =

DISTINCTCOUNT(FactOrderItem\[customer\_id])

```

## 3.2 Repeat Customers

Counts customers who placed more than one
distinct order within the current filter context.

```DAX

Repeat Customers =

COUNTROWS(

&#x20;   FILTER(

&#x20;       VALUES(FactOrderItem\[customer\_id]),

&#x20;       \[Total Orders] > 1

&#x20;   )

)

```

## 3.3 Repeat Customer Rate %

Calculates the percentage of repeat customers.

```DAX

Repeat Customer Rate % =

DIVIDE(

&#x20;   \[Repeat Customers],

&#x20;   \[Total Customers]

)

```

## 3.4 Average Orders per Customer

```DAX

Average Orders per Customer =

DIVIDE(

&#x20;   \[Total Orders],

&#x20;   \[Total Customers]

)

```

# 4. Reporting Considerations

- Percentage measures are formatted as percentages.
- Financial measures use appropriate decimal formatting.
- DIVIDE handles zero denominators.
- Distinct order counts prevent item-level duplication.
- Delivery calculations exclude canceled shipments
  where applicable.
- Shipping variance is calculated at order level.
