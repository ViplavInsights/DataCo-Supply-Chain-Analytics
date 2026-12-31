SELECT current_database();

--- CREATING TABLE.

CREATE TABLE supply_chain_orders(
-- ORDER CUSTOMER IDENTIFIER.
order_item_id BIGINT PRIMARY KEY,
order_id BIGINT,
shipping_date TIMESTAMP,
order_status TEXT,
customer_id BIGINT,
customer_segment TEXT,
market TEXT,
order_date TIMESTAMP,
order_region TEXT,
order_country TEXT,

-- PRODUCT INFORMATION.
department_name TEXT,
category_id BIGINT,
category_name TEXT,
product_id BIGINT,
product_name TEXT,

-- SHIPPING INFORMATION.
shipping_mode TEXT,
delivery_status TEXT,
late_delivery_risk INT,
days_shipping_real INT,
days_shipping_scheduled INT,

-- FINANCIAL INFORMATION.
quantity INT,
unit_price NUMERIC(20,10),
gross_sales NUMERIC(20,10),
discount_amount NUMERIC(20,10),
discount_rate NUMERIC(20,10),
net_sales NUMERIC(20,10),
order_item_profit NUMERIC(20,10),

-- DERIVED COLUMN.
shipping_variance_days INT

);

SELECT COUNT(*) FROM supply_chain_orders;

--- IMPORTING DATA.
COPY supply_chain_orders
FROM '/path/to/dataco_supply_chain_cleaned.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE,
    DELIMITER ',',
    ENCODING 'UTF8'
);

SELECT * FROM supply_chain_orders;
-- 1. COUNTING ROWS.
SELECT COUNT(*) AS total_rows
FROM supply_chain_orders;

-- 2. PREVIEW THE ACTUAL RECORDS.
SELECT * FROM supply_chain_orders
ORDER BY order_item_id;

-- 3. VALIDATE UNIQUE IDs.
SELECT 
      COUNT(*) AS total_rows,
	  COUNT(DISTINCT order_item_id) AS unique_items,
	  COUNT(DISTINCT order_id) AS unique_orders,
	  COUNT(DISTINCT customer_id) AS unique_customer,
	  COUNT(DISTINCT product_id) AS unique_products
FROM supply_chain_orders;

-- 4. CHECK NULL VALUES.

SELECT 
     COUNT(*) AS total_rows,
	 COUNT(*) - COUNT(order_id) AS null_order_id,
	 COUNT(*) - COUNT(order_date) AS null_order_date,
	 COUNT(*) - COUNT(net_sales) AS null_net_sales,
	 COUNT(*) - COUNT(order_item_profit) AS null_order_item_profit,
	 COUNT(*) - COUNT(shipping_variance_days) AS null_shipping_variance
FROM supply_chain_orders;	 

-- 5. CONFIRM THAT NULL SHIPPING VARIANCE BELONGS TO CANCELED SHIPMENTS.

SELECT 
      delivery_status,
	  COUNT(*) AS total_rows,
	  COUNT(*) - COUNT(shipping_variance_days)
	    AS null_variance_rows
FROM supply_chain_orders
GROUP BY delivery_status
ORDER BY delivery_status;

-- 6. VALIDATE BOTH DATE COLUMNS.
SELECT 
      MIN(order_date) AS earliest_order,
	  MAX(order_date) AS latest_order,
	  MIN(shipping_date) AS earliest_shipping,
	  MAX(shipping_date) AS latest_shipping
FROM supply_chain_orders;	  

SELECT category_name,
     COUNT(DISTINCT category_name)
FROM supply_chain_orders
GROUP BY category_name;

-- 7. VERIFY THE ORDER LEVEL GRAIN.
-- SHIPPING, CUSTOMER, GEOGRAPHICAL DETAILS.
WITH order_checks AS(
     SELECT 
	       order_id,
		   COUNT(DISTINCT customer_id) AS customers,
		   COUNT(DISTINCT order_date) AS order_dates,
		   COUNT(DISTINCT delivery_status) AS statuses,
		   COUNT(DISTINCT shipping_mode) AS shipping_modes,
		   COUNT(DISTINCT order_region) AS regions
     FROM supply_chain_orders 
	 GROUP BY order_id
)
SELECT 
      COUNT(*) FILTER (
	       WHERE customers > 1
		   ) AS conflicting_customers,

	  COUNT(*) FILTER(
           WHERE order_dates > 1
	       ) AS conflicting_dates,

	  COUNT(*) FILTER(
           WHERE statuses > 1
	      )	 AS conflicting_delivery_status,

	  COUNT(*) FILTER(
	       WHERE shipping_modes > 1
          )  AS conflicting_shipping_modes,

	  COUNT(*) FILTER(
	       WHERE regions > 1
          )  AS conflicting_regions

FROM order_checks;

--- 8. CREATING FINAL ANALYTICS SCHEMA.
CREATE SCHEMA IF NOT EXISTS dataco_analytics;

--- PROJECT SQL 1- Order-level reporting view.
CREATE OR REPLACE VIEW dataco_analytics.v_order_level AS 

SELECT 
     order_id,

	 MIN(order_date) AS order_date,
	 MIN(shipping_date) AS shipping_date,
	 MIN(order_status) AS order_status,

	 MIN(customer_id) AS customer_id,
	 MIN(customer_segment) AS customer_segment,

     MIN(market) AS market,
	 MIN(order_region) AS order_region,
	 MIN(order_country) AS order_country,

	 MIN(shipping_mode) AS shipping_mode,
	 MIN(delivery_status) AS delivery_status,
	 MAX(late_delivery_risk) AS late_delivery_risk,

	 MIN(days_shipping_real) AS actual_shipping_days,
	 MIN(days_shipping_scheduled) AS scheduled_shipping_days,
	 MIN(shipping_variance_days) AS shipping_variance_days,

	 COUNT(*) AS item_count,
	 SUM(quantity) AS total_quantity,

	 SUM(gross_sales) AS gross_sales,
	 SUM(discount_amount) AS discount_amount,
	 SUM(net_sales) AS net_sales,
	 SUM(order_item_profit) AS order_item_profit

FROM supply_chain_orders
GROUP BY order_id;

--- CHECKING THE VIEW.
SELECT
      COUNT(*) AS orders,
	  SUM(item_count) AS item_rows,
	  ROUND(SUM(net_sales), 2) AS net_sales,
	  ROUND(SUM(order_item_profit), 2) AS profit
FROM dataco_analytics.v_order_level;	  

--- 9. FINANCIAL AND COMMERCIAL KPI SUMMARY.
--- PROJECT SQL 2- Executive Overview KPIs.
 SELECT
       COUNT(DISTINCT order_id) AS total_orders,
	   COUNT(*) AS total_order_items,
	   COUNT(customer_id) AS total_customers,
	   COUNT(product_id) AS total_products,
	   SUM(quantity) AS total_quantity,
	   ROUND(SUM(gross_sales), 2) AS gross_sales,
	   ROUND(SUM(discount_amount), 2) AS total_discount,
	   ROUND(SUM(net_sales), 2) AS net_sales,
	   ROUND(SUM(order_item_profit), 2) AS profit,
	   ROUND(
            SUM(net_sales)/NULLIF(COUNT(DISTINCT order_id),0),2
	   ) AS aov,

	   ROUND(
            100.0 * SUM(order_item_profit) / NULLIF(SUM(net_sales),0),2
	   ) AS profit_margin_pct,

	   ROUND(
            100.0 * SUM(discount_amount)/NULLIF(SUM(gross_sales),0), 2
			) AS discount_pct
FROM supply_chain_orders;

--- 10. SEPARATE CANCELED AND NON-CANCELED RECORDS.
--- PROJECT SQL 3- FINANCIAL-STATUS FINANCIAL RECONCILIATION.
SELECT delivery_status,
      COUNT(DISTINCT order_id) AS orders,
	  ROUND(SUM(net_sales), 2) AS net_sales,
	  ROUND(SUM(order_item_profit), 2) AS profit
FROM supply_chain_orders
GROUP BY delivery_status
ORDER BY net_sales;

--- 11. SHIPPING KPI SUMMARY.
--- PROJECT SQL 4- ORDER-LEVEL DELIVERY KPIs.
  SELECT  
	COUNT(*) AS total_oders,
	COUNT(*) FILTER(
	 WHERE delivery_status = 'Shipping canceled') AS canceled_order,

	COUNT(*) FILTER(
      WHERE delivery_status <> 'Shipping canceled') AS eligible_orders,
 	 
    COUNT(*) FILTER(
      WHERE delivery_status = 'Late delivery') AS late_orders,

	COUNT(*) FILTER(
      WHERE delivery_status = 'Shipping on time') AS on_time_orders,

	COUNT(*) FILTER(
      WHERE delivery_status = 'Advance shipping') AS advance_orders,

    ROUND(
     100*COUNT(*) FILTER(
	 WHERE delivery_status = 'Late delivery')/ NULLIF(COUNT(*) FILTER(
	 WHERE delivery_status <> 'Shipping canceled'), 0),2
	) AS late_delivery_rate_pct,

	 ROUND(
     100*COUNT(*) FILTER(
	 WHERE delivery_status = 'Shipping canceled')/NULLIF(COUNT(*),0), 2) 
	 AS cancellation_rate_pct,

	 ROUND(AVG(actual_shipping_days)FILTER(WHERE delivery_status <> 'Shipping canceled'), 2)
	 AS avg_actual_shipping_days,

	  ROUND(AVG(shipping_variance_days)FILTER(WHERE delivery_status <> 'Shipping canceled'), 2)
	 AS avg_shipping_variance_days

	 FROM dataco_analytics.v_order_level;
--- ALTER
--- 12. REPEAT CUSTOMERS AND RECORDED CUSTOMERS VALUE.
--- PROJECT SQL 5- CUSTOMER SUMMARY.
SELECT * FROM supply_chain_orders;

WITH customer_summary AS (
    SELECT
        customer_id,

        COUNT(*) AS total_orders,
        SUM(net_sales) AS customer_net_sales,
        SUM(total_profit) AS customer_profit

    FROM dataco_analytics.v_order_level
    GROUP BY customer_id
)
SELECT
    COUNT(*) AS total_customers,

    COUNT(*) FILTER (
        WHERE total_orders > 1
    ) AS repeat_customers,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE total_orders > 1
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS repeat_customer_pct,

    ROUND(
        AVG(total_orders), 2
    ) AS avg_orders_per_customer,

    ROUND(
        AVG(customer_net_sales), 2
    ) AS avg_recorded_customer_sales

FROM customer_summary;
 	
-- 13. Business Question 1 — Which regions and product categories drive the highest order volume and net sales?
-- Objective: Identify the strongest markets, regions and product categories based on recorded net sales and order volume   
-- 1A. MARKET LEVEL PERFORMANCE.
-- PROJECT SQL 6
 
SELECT
    market,

    COUNT(*) AS total_orders,

    ROUND(SUM(net_sales), 2) AS net_sales,

    ROUND(SUM(total_profit), 2) AS profit,

    ROUND(
        100.0 * SUM(net_sales)
        / NULLIF(
            SUM(SUM(net_sales)) OVER (), 0
        ),
        2
    ) AS sales_contribution_pct

FROM dataco_analytics.v_order_level

GROUP BY market

ORDER BY net_sales DESC;

--1B. REGION LEVEL PERFORMANCE.
-- PROJECT SQL 7-
SELECT
    order_region,

    COUNT(*) AS total_orders,

    ROUND(SUM(net_sales), 2) AS net_sales,

    ROUND(SUM(total_profit), 2) AS profit,

    ROUND(
        100.0 * SUM(net_sales)
        / NULLIF(
            SUM(SUM(net_sales)) OVER (), 0
        ),
        2
    ) AS sales_contribution_pct

FROM dataco_analytics.v_order_level

GROUP BY order_region

ORDER BY net_sales DESC;

-- 1C. CATEGORY LEVEL PERFORMANCE.
-- PROJECT SQL 7-
SELECT
    category_id,
    category_name,

    COUNT(*) AS item_rows,

    COUNT(DISTINCT order_id) AS orders_containing_category,

    SUM(quantity) AS quantity,

    ROUND(SUM(net_sales), 2) AS net_sales,

    ROUND(SUM(order_item_profit), 2) AS profit

FROM public.supply_chain_orders

GROUP BY
    category_id,
    category_name

ORDER BY net_sales DESC;

-- 14-BUSINESS QUESTION 2- HOW DOES SHIPPING PERFORMANCE VARY BY SHIPPPING MODE.
-- OBJECTIVE - EVALUATE THE NUMBER OF ORDERS, DELIVERY TIMELINESS, ACTUAL SHIPPING DAYS AND SHIPPING VARIANCE ACROSS SHIPPING METHODS.
-- 2A. DELIVERY-STATUS DISTRIBUTION.
-- PROJECT SQL 8-
SELECT
     delivery_status,
	 COUNT(*) AS total_orders
FROM dataco_analytics.v_order_level
GROUP BY delivery_status
ORDER BY total_orders DESC;

-- 2B. SHIPPING MODE PERFORMANCE.
-- PROJECT SQL 9-

SELECT
    shipping_mode,

    COUNT(*) AS eligible_orders,

    COUNT(*) FILTER (
        WHERE delivery_status = 'Late delivery'
    ) AS late_orders,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE delivery_status = 'Late delivery'
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS late_rate_pct,

    ROUND(
        AVG(actual_shipping_days), 2
    ) AS avg_actual_days,

    ROUND(
        AVG(scheduled_shipping_days), 2
    ) AS avg_scheduled_days,

    ROUND(
        AVG(shipping_variance_days), 2
    ) AS avg_variance_days

FROM dataco_analytics.v_order_level

WHERE delivery_status <> 'Shipping canceled'

GROUP BY shipping_mode

ORDER BY eligible_orders DESC;

---15-BUSINESS QUESTION 3- WHICH MARKETS AND REGIONS HAVE THE HIGHEST LATE-DELIVERY RISK.
--OBJECTIVE- IDENTIFY GEOGRAPHICAL CONCENTRATIONS OF LATE SHIPPING.
-- 3A. PROJECT SQL 10.
SELECT
     market,
	 COUNT(*) AS eligible_orders,
	 COUNT(*)FILTER(
       WHERE delivery_status = 'Late delivery'
	 ) AS late_orders,

	 ROUND(
      100.0*COUNT(*) FILTER(
         WHERE delivery_status ='Late delivery'
	  )/NULLIF(COUNT(*),0),2
	 ) AS late_rate_pct
FROM dataco_analytics.v_order_level
WHERE delivery_status<>'Shipping canceled'
GROUP BY market
ORDER BY late_rate_pct DESC;

--3B. REGION-LEVEL LATE-DELIVERY ANALYSIS.
--PROJECT SQL 11-
SELECT
     order_region,
	 COUNT(*) AS eligible_orders,
	 COUNT(*)FILTER(
       WHERE delivery_status = 'Late delivery'
	 ) AS late_orders,

	 ROUND(
      100.0*COUNT(*) FILTER(
         WHERE delivery_status ='Late delivery'
	  )/NULLIF(COUNT(*),0),2
	 ) AS late_rate_pct
FROM dataco_analytics.v_order_level
WHERE delivery_status<>'Shipping canceled'
GROUP BY order_region
HAVING COUNT(*)>=500
ORDER BY late_rate_pct DESC;
	 
--3C. HIGHEST LATE ORDER VOLUME.
-- PROJECT SQL 12-
SELECT
     order_region,
	 COUNT(*) AS eligible_orders,
	 COUNT(*)FILTER(
       WHERE delivery_status = 'Late delivery'
	 ) AS late_orders,

	 ROUND(
      100.0*COUNT(*) FILTER(
         WHERE delivery_status ='Late delivery'
	  )/NULLIF(COUNT(*),0),2
	 ) AS late_rate_pct
FROM dataco_analytics.v_order_level
WHERE delivery_status<>'Shipping canceled'
GROUP BY order_region
HAVING COUNT(*)>=500
ORDER BY late_orders DESC;

---16. BUSINESS QUESTION 4- WHICH CATEGORIES AND CUSTOMER SEGMENTS ARE MORE PROFITABLE.
--OBJECTIVE- IDENTIFY THE BUSINESS GROUPS THAT GENERATE THE HIGHEST RECORDED PROFIT AND EXAMINE
-- THEIR MARGINS.
--4A. CATEGORY-LEVEL PROFITABLITY.
--PROJECT SQL 13.
SELECT
    category_id,
	category_name,
	COUNT(DISTINCT order_id) AS orders_containing_category,
	ROUND(SUM(net_sales), 2) AS net_sales,
	ROUND(SUM(order_item_profit), 2) AS profit,
	ROUND(
       100.0*SUM(order_item_profit)/NULLIF(SUM(net_sales),0), 2
	) AS profit_margin_pct
FROM supply_chain_orders
GROUP BY category_id,category_name
ORDER BY profit DESC;

--4B. CUSTOMER-SEGMENT PROFITABILITY.
--PROJECT SQL 14.
SELECT 
     customer_segment,
	 COUNT(*) AS orders,
	 ROUND(SUM(net_sales), 2) AS net_sales,
	 ROUND(SUM(total_profit), 2) AS profit,
	 ROUND(
       100.0*SUM(total_profit)/NULLIF(SUM(net_sales),0),2
	 ) AS profit_margin_pct
FROM  dataco_analytics.v_order_level
GROUP BY customer_segment
ORDER BY profit DESC;

---4C. LOSS MAKING ORDERS.
--HOW MANY ORDERS HAVE NEGATIVE TOTAL PROFITS.
-- PROJECT SQL 14.
SELECT 
    COUNT(*) AS total_orders,
	COUNT(*)FILTER(
     WHERE total_profit<0
	) AS loss_orders,

	COUNT(*) FILTER(
     WHERE total_profit = 0
	) AS zero_profit_orders,

    COUNT(*) FILTER(
     WHERE total_profit > 0
	) AS profitable_orders,

	ROUND(
     100.0*COUNT(*)FILTER(
    WHERE total_profit<0)/NULLIF(COUNT(*),0),2) AS loss_order_rate_pct
FROM dataco_analytics.v_order_level;

---BUSINESS QUESTION 5- HOW DO DISCOUNT RELATE TO PROFITABILITY.
/*OBJECTIVE- COMPARE SALES, PROFIT MARGINS, AND NEGATIVE-PROFIT FREQUENCY ACROSS DIFFERENT
DISCOUNT LEVELS*/
--5A. GROUP RECORDS INTO DISCOUNT BANDS.
--PROJECT SQL 15.
WITH discounted_items AS(
   SELECT
       order_item_id,
	   order_id,
	   net_sales,
	   order_item_profit,

		  CASE
		    WHEN ROUND(discount_rate*100,0) = 0
			    THEN '0%'
			WHEN ROUND(discount_rate * 100,0) <= 5
			    THEN '1-5%'
			WHEN ROUND(discount_rate * 100,0) <= 10
			    THEN '6-10%'
			WHEN ROUND(discount_rate * 100,0) <= 15
			    THEN '11-15'
			WHEN ROUND(discount_rate * 100,0) <= 20
			    THEN '16-20'
			ELSE '21-25%'
		END AS discount_band,

		CASE 
		   WHEN ROUND(discount_rate * 100,0) = 0
		     THEN 1
		   WHEN ROUND(discount_rate * 100,0) <= 5
		     THEN 2
           WHEN ROUND(discount_rate * 100,0) <=10
		     THEN 3
		   WHEN ROUND(discount_rate * 100,0) <=15
		     THEN 4	 
            WHEN ROUND(discount_rate * 100,0) <=20
		     THEN 5
			 ELSE 6
			 END AS band_order
FROM supply_chain_orders			 
)

SELECT 
    discount_band,
	COUNT(*) AS item_rows,
	COUNT(DISTINCT order_id) AS orders_with_discount_band,
	ROUND(SUM(net_sales), 2) AS net_sales,
	ROUND(SUM(order_item_profit), 2) AS profit,
	ROUND(
     100.0 * SUM(order_item_profit)/NULLIF(SUM(net_sales),0),2
	) AS profit_margin_pct,
	COUNT(*)FILTER(
      WHERE order_item_profit < 0) AS loss_items,
	ROUND(
      100.0 *COUNT(*)FILTER(
         WHERE order_item_profit<0)/NULLIF(COUNT(*),0),2
	  ) AS loss_item_rate_pct
FROM discounted_items
GROUP BY discount_band, band_order
ORDER BY band_order;
	  
--5B- CALCULATE THE OVERALL WEIGHTED DISCOUNT RATE.
-- PROJECT SQL 16-
SELECT
     ROUND(SUM(gross_sales),2) AS gross_sales,
	 ROUND(SUM(discount_amount), 2) AS discount_amount,
	 ROUND(
      100.0*SUM(discount_amount)/NULLIF(SUM(gross_sales),0),2
	 ) AS weighted_discount_pct
FROM supply_chain_orders;	 

-- BUSINESS QUESTION 6- WHERE DO DELIVERY PROBLEMS OVERLAP WITH WEAK PROFITABILITY.
--6A. REGIONAL DELIVERY-PROFITABILITY RISK SCREEN.
--PROJECT SQL 17-
WITH regional_performance AS (
    SELECT
	   order_region,
	   COUNT(*) AS eligible_orders,
	   COUNT(*)FILTER(
         WHERE delivery_status = 'Late delivery'
	   ) AS late_orders,
	   SUM(net_sales) AS net_sales,
	   SUM(total_profit) AS profit
FROM dataco_analytics.v_order_level
WHERE delivery_status <> 'Shipping canceled'
GROUP BY order_region
),
company_benchmark AS (
   SELECT
      COUNT(*) AS eligible_orders,
	   COUNT(*)FILTER(
         WHERE delivery_status = 'Late delivery'
	   ) AS late_orders,
	   SUM(net_sales) AS net_sales,
	   SUM(total_profit) AS profit
FROM dataco_analytics.v_order_level
WHERE delivery_status <> 'Shipping canceled'
)
SELECT
r.order_region,
r.eligible_orders,
r.late_orders,

ROUND(
   100.0 * r.late_orders/NULLIF(r.eligible_orders,0)
,2) AS late_rate_pct,

ROUND(
100.0 * r.profit/NULLIF(r.net_sales,0),2
) AS profit_margin_pct,
ROUND(r.net_sales,2) AS net_sales
FROM regional_performance AS r
CROSS JOIN company_benchmark AS b
WHERE r.eligible_orders >=500
AND r.late_orders::numeric/
    NULLIF(r.eligible_orders,0)>
	b.late_orders::numeric/
	NULLIF(b.eligible_orders,0)
AND r.profit/NULLIF(r.net_sales,0)<
    b.profit/NULLIF(b.net_sales,0)
ORDER BY late_rate_pct DESC;

--6B. ARE LATE DELIVERIES ASSOCIATED WITH MORE LOSS-MAKING ORDERS.
-- PROJECT SQL 18.
SELECT
    delivery_status,
	COUNT(*) AS orders,
	COUNT(*)FILTER(
      WHERE total_profit < 0) AS loss_order,
	ROUND(
      100.0 * COUNT(*)FILTER(
            WHERE total_profit<0)/NULLIF(COUNT(*),0),2
	  ) AS loss_orders_pct,
	  ROUND(SUM(net_sales), 2) AS net_sales,
	  ROUND(
         100.0 * SUM(total_profit)/NULLIF(SUM(net_sales), 0),2
	  ) AS profit_margin_pct
FROM dataco_analytics.v_order_level
WHERE delivery_status <> 'Shipping canceled'
GROUP BY delivery_status
ORDER BY orders DESC;

--SUPPORTING ANALYSIS 1- MONTHLY SALES, PROFIT AND OTHER TRENDS.
-- PROJECT SQL 19- MONTHLY KPI VIEW.

-- PROJECT SQL 19
-- MONTHLY SALES, PROFIT AND ORDER TRENDS
-- Safe replacement of the monthly reporting view

BEGIN;

-- Remove only the existing monthly KPI view
DROP VIEW IF EXISTS dataco_analytics.v_monthly_kpis
RESTRICT;

-- Create the new monthly KPI view
CREATE VIEW dataco_analytics.v_monthly_kpis AS

SELECT
    DATE_TRUNC('month', order_date)::date AS month_start,

    COUNT(*) AS total_orders,

    SUM(item_count) AS order_item_rows,

    SUM(total_quantity) AS quantity,

    SUM(net_sales) AS net_sales,

    SUM(total_profit) AS profit,

    COUNT(*) FILTER (
        WHERE delivery_status <> 'Shipping canceled'
    ) AS eligible_orders,

    COUNT(*) FILTER (
        WHERE delivery_status = 'Late delivery'
    ) AS late_orders

FROM dataco_analytics.v_order_level

GROUP BY DATE_TRUNC('month', order_date);

COMMIT;

SELECT
    column_name
FROM information_schema.columns
WHERE table_schema = 'dataco_analytics'
  AND table_name = 'v_monthly_kpis'
ORDER BY ordinal_position;

-- Monthly sales and profit query.
SELECT
    month_start,

    total_orders,

    order_item_rows,

    quantity,

    ROUND(net_sales, 2) AS net_sales,

    ROUND(profit, 2) AS profit,

    ROUND(
        net_sales / NULLIF(total_orders, 0),
        2
    ) AS aov,

    ROUND(
        100.0 * profit / NULLIF(net_sales, 0),
        2
    ) AS profit_margin_pct

FROM dataco_analytics.v_monthly_kpis

ORDER BY month_start;
-- FINAL VALIDATION BEFORE PROJECT SQL 20.
SELECT
    COUNT(*) AS total_months,

    SUM(total_orders) AS total_orders,

    SUM(order_item_rows) AS total_item_rows,

    ROUND(SUM(net_sales), 2) AS total_net_sales,

    ROUND(SUM(profit), 2) AS total_profit,

    SUM(eligible_orders) AS eligible_orders,

    SUM(late_orders) AS late_orders

FROM dataco_analytics.v_monthly_kpis;

--Supporting Analysis 2 — Month-over-Month sales growth
--Project SQL 20 — MoM growth.

WITH monthly_comparison AS(
     SELECT
	    month_start,
		total_orders,
		net_sales,
		profit,
		LAG(net_sales)OVER(
             ORDER BY month_start
		) AS previous_month_sales,

		LAG(total_orders)OVER(
          ORDER BY month_start
		) AS previous_month_orders
FROM dataco_analytics.v_monthly_kpis		
)
 SELECT 
    month_start,
	total_orders,
	ROUND(net_sales,2) AS net_sales,
	ROUND(
      100.0 *(net_sales - previous_month_sales)/
	  NULLIF(previous_month_sales, 0), 2
	) AS sales_mom_pct,

	ROUND(   
	   100.0 *(total_orders - previous_month_orders)/
	   NULLIF(previous_month_orders,0), 2) AS orders_mom_pct
FROM monthly_comparison
ORDER BY month_start;

--SUPPORTING ANALYSIS 3- YEAR-OVER-YEAR GROWTH.
-- PROJECT SQL 21 - ANNUAL GROWTH.
WITH yearly AS(
 SELECT 
    EXTRACT(YEAR FROM order_date)::int AS year,
	COUNT(*) AS total_orders,
	SUM(net_sales) AS net_sales,
	SUM(total_profit) AS profit
FROM dataco_analytics.v_order_level
    WHERE order_date >= '2015-01-01'
	AND order_date <= '2018-01-01'
  GROUP BY EXTRACT(YEAR FROM order_date) 	
),

comparison AS(
    SELECT
	 year,
	 total_orders,
	 net_sales,
	 profit,
	   LAG(total_orders)OVER(
	       ORDER BY year) AS previous_orders,
	   LAG(net_sales)OVER(
          ORDER BY year
	   ) AS previous_sales
	   FROM yearly
)
    SELECT
	 year,
	 total_orders,
	 ROUND(net_sales, 2) AS net_sales,
	 ROUND(profit, 2) AS profit,
	 ROUND(
        100.0 * (total_orders - previous_orders)/
		NULLIF(previous_orders, 0),2) AS sales_yoy_pct,
	 ROUND(
        100.0 * (net_sales - previous_sales)/
		NULLIF(previous_orders, 0),2
	 ) AS sales_yoy_pct
FROM comparison
ORDER BY year;
	 
-- SUPPORTING ANALYSIS 4- RUNNING SALES TOTALS AND MOVING AVERAGES.
-- PROJECT SQL 22 - CUMULATIVE AND MOVING-AVERAGE SALES.
SELECT
   month_start,
   ROUND(net_sales,2) AS monthly_sales,
   ROUND(
    SUM(net_sales)OVER(
     ORDER BY month_start
	  ROWS BETWEEN 
	    UNBOUNDED PRECEDING
		 AND CURRENT ROW
	),2
   ) AS cumulative_sales,

     ROUND(
       AVG(net_sales)OVER(
           ORDER BY month_start

		   ROWS BETWEEN 
		    2 PRECEDING 
			 AND CURRENT ROW
	   ),2
	 ) AS moving_avg_3m
FROM dataco_analytics.v_monthly_kpis
 WHERE month_start >='2017-01-01'
   AND month_start <'2018-01-01'
ORDER BY month_start;

-- SUPPORTING ANALYSIS 5 - TOP PRODUCTS USING WINDOW FUNCTIONS.
-- PROJECT SQL 23 - TOP PRODUCTS BY RECORDED NET SALES.
WITH product_sales AS(
   SELECT
    product_id,
	MIN(product_name) AS product_name,
	COUNT(DISTINCT order_id) AS orders,
	SUM(net_sales) AS sales,
	SUM(order_item_profit) AS profit
FROM supply_chain_orders
GROUP BY product_id
),
ranked_products AS (
   SELECT
    *,
	   ROW_NUMBER()OVER(
          ORDER BY sales DESC, product_id
	   ) AS product_rank
FROM product_sales	   
)
SELECT 
   product_rank,
   product_id,
   product_name,
   orders,
   ROUND(sales,2) AS net_sales,
   ROUND(profit,2) AS profit
FROM ranked_products
WHERE product_rank <= 10
ORDER BY product_rank;

-- Supporting Analysis 6 — Customer-segment and repeat-purchase analysis.
-- Project SQL 24 — Repeat customers by segment.
WITH customers AS (
    SELECT
        customer_id,

        MIN(customer_segment) AS customer_segment,

        COUNT(*) AS total_orders,

        SUM(net_sales) AS customer_net_sales

    FROM dataco_analytics.v_order_level

    GROUP BY customer_id
)

SELECT
    customer_segment,

    COUNT(*) AS customers,

    COUNT(*) FILTER (
        WHERE total_orders > 1
    ) AS repeat_customers,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE total_orders > 1
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS repeat_customer_pct,

    ROUND(
        AVG(customer_net_sales), 2
    ) AS avg_recorded_customer_sales

FROM customers

GROUP BY customer_segment

ORDER BY customers DESC;

-- Supporting Analysis 7 — Order-status quality and financial exposure.
-- Project SQL 25 — Order status analysis.
SELECT
    order_status,

    COUNT(*) AS orders,

    ROUND(SUM(net_sales), 2) AS recorded_net_sales,

    ROUND(SUM(total_profit), 2) AS recorded_profit

FROM dataco_analytics.v_order_level

GROUP BY order_status

ORDER BY orders DESC;

-- Project SQL 26 - Create the category performance view.
CREATE OR REPLACE VIEW dataco_analytics.v_category_kpis AS

SELECT
    category_id,
    category_name,

    COUNT(*) AS item_rows,

    COUNT(DISTINCT order_id) AS orders_containing_category,

    SUM(quantity) AS quantity,

    SUM(gross_sales) AS gross_sales,

    SUM(discount_amount) AS discount_amount,

    SUM(net_sales) AS net_sales,

    SUM(order_item_profit) AS profit

FROM supply_chain_orders

GROUP BY category_id, category_name;

-- VERIFYING.
SELECT
    COUNT(*) AS categories,
    SUM(item_rows) AS item_rows,
    ROUND(SUM(net_sales), 2) AS net_sales,
    ROUND(SUM(profit), 2) AS profit

FROM dataco_analytics.v_category_kpis;

-- Project SQL 27 - Create the regional performance view.
CREATE OR REPLACE VIEW dataco_analytics.v_region_kpis AS

SELECT
    order_region,

    COUNT(*) AS total_orders,

    COUNT(*) FILTER (
        WHERE delivery_status <> 'Shipping canceled'
    ) AS eligible_orders,

    COUNT(*) FILTER (
        WHERE delivery_status = 'Late delivery'
    ) AS late_orders,

    COUNT(*) FILTER (
        WHERE delivery_status = 'Shipping canceled'
    ) AS canceled_orders,

    SUM(net_sales) AS recorded_net_sales,

    SUM(total_profit) AS recorded_profit,

    SUM(net_sales) FILTER (
        WHERE delivery_status <> 'Shipping canceled'
    ) AS eligible_net_sales,

    SUM(total_profit) FILTER (
        WHERE delivery_status <> 'Shipping canceled'
    ) AS eligible_profit

FROM dataco_analytics.v_order_level

GROUP BY order_region;

-- VERIFYING.
SELECT
    COUNT(*) AS total_regions,

    SUM(total_orders) AS total_orders,

    SUM(eligible_orders) AS eligible_orders,

    SUM(late_orders) AS late_orders,

    SUM(canceled_orders) AS canceled_orders,

    ROUND(SUM(recorded_net_sales), 2)
        AS recorded_net_sales

FROM dataco_analytics.v_region_kpis;

-- Project SQL 28 — Financial reconciliation.
SELECT
    'Source Items' AS source,
    ROUND(SUM(net_sales), 2) AS net_sales,
    ROUND(SUM(order_item_profit), 2) AS profit
FROM public.supply_chain_orders

UNION ALL

SELECT
    'Order View',
    ROUND(SUM(net_sales), 2),
    ROUND(SUM(total_profit), 2)
FROM dataco_analytics.v_order_level

UNION ALL

SELECT
    'Monthly View',
    ROUND(SUM(net_sales), 2),
    ROUND(SUM(profit), 2)
FROM dataco_analytics.v_monthly_kpis

UNION ALL

SELECT
    'Region View',
    ROUND(SUM(recorded_net_sales), 2),
    ROUND(SUM(recorded_profit), 2)
FROM dataco_analytics.v_region_kpis

UNION ALL

SELECT
    'Category View',
    ROUND(SUM(net_sales), 2),
    ROUND(SUM(profit), 2)
FROM dataco_analytics.v_category_kpis;

-- Project SQL 29 - Validate delivery flags and NULL values.
SELECT
    COUNT(*) FILTER (
        WHERE delivery_status = 'Shipping canceled'
          AND shipping_variance_days IS NOT NULL
    ) AS canceled_with_variance,

    COUNT(*) FILTER (
        WHERE delivery_status <> 'Shipping canceled'
          AND shipping_variance_days IS NULL
    ) AS noncanceled_without_variance,

    COUNT(*) FILTER (
        WHERE late_delivery_risk = 1
          AND delivery_status <> 'Late delivery'
    ) AS inconsistent_late_risk,

    COUNT(*) FILTER (
        WHERE late_delivery_risk = 0
          AND delivery_status = 'Late delivery'
    ) AS missed_late_risk

FROM supply_chain_orders;

-- INVESTIGATING.
SELECT
    ROUND(
        SUM(gross_sales), 2
    ) AS gross_sales,

    ROUND(
        SUM(discount_amount), 2
    ) AS discount_amount,

    ROUND(
        SUM(net_sales), 2
    ) AS recorded_net_sales,

    ROUND(
        SUM(
            gross_sales - discount_amount - net_sales
        ), 2
    ) AS reconciliation_difference

FROM supply_chain_orders;

-- Project SQL 30 — Data-composition validation.
SELECT
    DATE_TRUNC('month', order_date)::date AS month,

    COUNT(DISTINCT order_id) AS total_orders,

    COUNT(*) AS item_rows,

    ROUND(
        COUNT(*)::numeric
        / NULLIF(COUNT(DISTINCT order_id), 0),
        2
    ) AS items_per_order

FROM public.supply_chain_orders

WHERE order_date >= '2017-09-01'
  AND order_date < '2018-02-01'

GROUP BY DATE_TRUNC('month', order_date)

ORDER BY month;