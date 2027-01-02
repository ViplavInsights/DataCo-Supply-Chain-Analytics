# Business Insights and Recommendations

## 1. Executive Summary

This analysis examines 180,519 order items across
65,752 customer orders between January 2015 and
January 2018.

The project evaluates commercial performance,
delivery efficiency, customer behaviour and
profitability across geographical markets,
product categories and shipping methods.

The analysis identifies delivery reliability
and loss-making orders as important areas for
further operational investigation.

## 2. Executive KPI Summary

| KPI | Result |
|---|---:|
| Recorded Net Sales | 33,054,402.38 |
| Total Profit | 3,966,902.97 |
| Profit Margin | 12.00% |
| Total Orders | 65,752 |
| Order Items | 180,519 |
| Total Quantity | 384,079 |
| Average Order Value | 502.71 |
| Total Customers | 20,652 |
| Repeat Customers | 11,768 |
| Repeat Customer Rate | 56.98% |
| Eligible Orders | 62,897 |
| Late Orders | 36,048 |
| Late Delivery Rate | 57.31% |
| Loss-Making Orders | 13,909 |
| Loss-Making Order Rate | 21.15% |

---

## 3. Market and Category Performance

### Business Question

Which markets and product categories generate
the highest recorded net sales?

### Findings

| Market | Recorded Net Sales |
|---|---:|
| Europe | 9,769,198.32 |
| LATAM | 9,235,762.09 |
| Pacific Asia | 7,434,262.65 |
| USCA | 4,553,499.92 |
| Africa | 2,061,679.39 |

Europe generated the highest recorded net sales,
followed by LATAM and Pacific Asia.

Europe and LATAM together contributed approximately
57.49% of total recorded net sales.

Fishing was the highest-performing product category
by recorded net sales, generating approximately
6.23 million.

Cleats generated approximately 3.98 million.

### Business Implication

A significant proportion of recorded sales is
concentrated in a limited number of markets and
product categories.

Service disruptions in these areas could affect
a substantial portion of business activity.

### Recommendations

- Prioritise inventory availability in high-sales markets.
- Review fulfilment capacity in Europe and LATAM.
- Monitor profitability alongside category sales.
- Investigate growth opportunities in smaller markets.
- Evaluate demand patterns before expanding inventory.

---

## 4. Shipping Mode Performance

### Business Question

How does delivery performance vary across
shipping methods?

### Findings

| Shipping Mode | Eligible Orders | Late Orders | Late Rate |
|---|---:|---:|---:|
| First Class | 9,602 | 9,602 | 100.00% |
| Second Class | 12,256 | 9,803 | 79.99% |
| Same Day | 3,407 | 1,648 | 48.37% |
| Standard Class | 37,632 | 14,995 | 39.85% |

First Class recorded the highest late delivery rate.

Standard Class recorded the lowest late delivery
rate but contributed the largest number of late
orders because of its higher order volume.

### Business Implication

Shipping methods with shorter scheduled timelines
may face greater difficulty meeting recorded
delivery expectations.

The 100% First Class late rate requires additional
validation of scheduling rules and source data.

### Recommendations

- Audit First Class delivery-status definitions.
- Compare actual and scheduled shipping durations.
- Investigate processing and dispatch delays.
- Review service commitments for each shipping mode.
- Prioritise Standard Class when investigating
  opportunities to reduce total late order volume.

---

## 5. Regional Delivery Risk

### Business Question

Which regions experience significant delivery
performance problems?

### Findings

The overall late delivery rate was 57.31%.

A minimum threshold of 500 eligible orders was
applied to selected regional comparisons.

| Region | Eligible Orders | Late Orders | Late Rate |
|---|---:|---:|---:|
| Western Europe | 9,563 | 5,585 | 58.40% |
| Central America | 9,001 | 5,156 | 57.28% |
| South Asia | 3,219 | 1,865 | 57.94% |
| Eastern Asia | 3,171 | 1,818 | 57.33% |
| West Asia | 1,935 | 1,132 | 58.50% |
| Eastern Europe | 1,246 | 723 | 58.03% |
| Central Africa | 533 | 320 | 60.04% |

Western Europe recorded the highest late order
volume, with 5,585 late orders.

Central Africa recorded a higher late delivery
rate but a considerably smaller order volume.

### Business Implication

Regional priorities depend on whether the objective
is to reduce the total number of delayed orders
or improve delivery reliability.

### Recommendations

- Prioritise Western Europe for late-volume reduction.
- Investigate delivery consistency in Central Africa.
- Compare regional shipping methods and schedules.
- Monitor both absolute late orders and late rates.
- Establish regional performance reviews.

---

## 6. Profitability and Loss-Making Orders

### Business Question

How profitable is the business, and what proportion
of orders generate losses?

### Findings

| Metric | Result |
|---|---:|
| Recorded Net Sales | 33,054,402.38 |
| Recorded Profit | 3,966,902.97 |
| Profit Margin | 12.00% |
| Loss-Making Orders | 13,909 |
| Loss-Making Order Rate | 21.15% |

Approximately one in five orders generated
negative recorded profit.

### Business Implication

Positive overall profitability can coexist with
a substantial number of loss-making transactions.

Monitoring only total sales may conceal important
order-level profitability issues.

### Recommendations

- Identify products frequently associated with losses.
- Review pricing and discount policies.
- Examine loss-making orders by customer segment.
- Introduce order-level profitability monitoring.
- Investigate the cost components behind negative profit.

---

## 7. Discount and Profitability Analysis

### Business Question

How are discount levels associated with
recorded profitability?

### Findings

| Discount Band | Profit Margin |
|---|---:|
| 0% | 13.09% |
| 1–5% | 11.82% |
| 6–10% | 12.30% |
| 11–15% | 11.77% |
| 16–20% | 11.66% |
| 21–25% | 12.52% |

Discount bands are based on rounded item-level
discount percentages.

Items without discounts recorded the highest
aggregate profit margin.

The relationship between discount levels and
profitability was not consistently linear.

### Business Implication

Discount-related profitability may depend on
product mix, customer behaviour, pricing and
other business factors.

The observed results alone cannot establish
whether discounts caused changes in profitability.

### Recommendations

- Evaluate discounts separately by product category.
- Monitor profit margins during promotional campaigns.
- Review discount bands associated with weaker margins.
- Test promotional strategies before wider adoption.
- Compare additional sales generated against margin impact.

---

## 8. Combined Delivery and Profitability Risk

### Business Question

Where do delivery problems overlap with
below-average profitability?

### Analytical Criteria

Regions were selected when they met all three
conditions:

- At least 500 eligible orders.
- Late delivery rate above the company benchmark.
- Eligible-order profit margin below the company benchmark.

### Benchmarks

| Metric | Benchmark |
|---|---:|
| Late Delivery Rate | 57.31% |
| Eligible-Order Profit Margin | 12.03% |

### Findings

Six regions met the combined risk criteria.

| Region | Late Rate | Eligible Profit Margin |
|---|---:|---:|
| Central Africa | 60.04% | 11.49% |
| West Asia | 58.50% | 11.44% |
| Western Europe | 58.40% | 12.01% |
| Eastern Europe | 58.03% | 11.44% |
| South Asia | 57.94% | 11.78% |
| Eastern Asia | 57.33% | 11.05% |

Western Europe represents a significant operational
priority because of its high late-order volume.

Eastern Asia recorded the lowest eligible-order
profit margin among the six flagged regions.

### Business Implication

These regions warrant investigation into both
delivery performance and commercial profitability.

The screening criteria identify potential risks
and do not establish that delivery delays directly
cause lower profitability.

### Recommendations

- Conduct regional operational performance reviews.
- Investigate Eastern Asia's profitability.
- Review fulfilment performance in Western Europe.
- Examine regional product and shipping method mix.
- Monitor delivery and profitability KPIs together.

---

## 9. Customer Purchasing Behaviour

### Findings

| Metric | Result |
|---|---:|
| Total Customers | 20,652 |
| Repeat Customers | 11,768 |
| Single-Order Customers | 8,884 |
| Repeat Customer Rate | 56.98% |
| Average Orders per Customer | 3.18 |

More than half of recorded customers placed
multiple orders during the analysis period.

Approximately 43.02% placed only one recorded order.

### Business Implication

Single-order customers represent a potential
audience for further engagement analysis.

Repeat purchasing does not independently measure
customer retention across fixed time periods.

### Recommendations

- Analyse time between consecutive purchases.
- Investigate customer behaviour by segment.
- Evaluate repeat purchasing by product category.
- Test targeted second-purchase campaigns.
- Develop cohort-based retention analysis.

---

## 10. Recommended Business Priorities

| Priority | Business Area | Recommended Action |
|---|---|---|
| High | Shipping reliability | Investigate First Class delivery performance |
| High | Regional operations | Review Western Europe late orders |
| High | Profitability | Investigate loss-making orders |
| High | Combined risk | Review six flagged regions |
| Medium | Discount strategy | Evaluate category-level promotional margins |
| Medium | Customer engagement | Investigate second-purchase opportunities |
| Medium | Market performance | Monitor high-sales market concentration |

## 11. Limitations

- The analysis uses historical transaction data.
- Recorded financial values are not independently
  verified accounting figures.
- Delivery classifications follow the source dataset.
- Shipping durations do not independently establish
  final customer receipt times.
- The analysis does not contain experimental evidence.
- January 2018 represents a partial reporting year.
- Recommendations require additional business
  validation before implementation.

## 12. Conclusion

The analysis identifies opportunities to investigate
delivery reliability, loss-making transactions,
regional operational risk and customer purchasing
behaviour.

Combining financial and operational indicators
provides a broader basis for prioritising business
investigations.

All recommendations are proposed actions.
No realised financial or operational improvements
are claimed.
