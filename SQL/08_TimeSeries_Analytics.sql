-- Orders By Year

SELECT
YEAR(order_date) AS order_year,
COUNT(*) AS total_orders
FROM orders
GROUP BY YEAR(order_date)
ORDER BY order_year;

-- Revenue By Year

SELECT
YEAR(order_date) AS order_year,
ROUND(SUM(total_order_value),2) AS revenue
FROM orders
GROUP BY YEAR(order_date)
ORDER BY order_year;

-- Average Order Value By Year

SELECT
YEAR(order_date) AS order_year,
ROUND(AVG(total_order_value),2)
AS avg_order_value
FROM orders
GROUP BY YEAR(order_date)
ORDER BY order_year;

-- Orders By Month

SELECT
YEAR(order_date) AS order_year,
MONTH(order_date) AS order_month,
COUNT(*) AS total_orders
FROM orders
GROUP BY
YEAR(order_date),
MONTH(order_date)
ORDER BY
order_year,
order_month;

-- Revenue By Month

SELECT
YEAR(order_date) AS order_year,
MONTH(order_date) AS order_month,
ROUND(SUM(total_order_value),2)
AS revenue
FROM orders
GROUP BY
YEAR(order_date),
MONTH(order_date)
ORDER BY
order_year,
order_month;

-- Average Order Value By Month

SELECT
YEAR(order_date) AS order_year,
MONTH(order_date) AS order_month,
ROUND(AVG(total_order_value),2)
AS avg_order_value
FROM orders
GROUP BY
YEAR(order_date),
MONTH(order_date)
ORDER BY
order_year,
order_month;

-- Delivery Time By Month

SELECT
YEAR(order_date) AS order_year,
MONTH(order_date) AS order_month,
ROUND(AVG(delivery_time_mins),2)
AS avg_delivery_time
FROM orders
GROUP BY
YEAR(order_date),
MONTH(order_date)
ORDER BY
order_year,
order_month;

-- Fulfillment Rate By Month

SELECT
YEAR(order_date) AS order_year,
MONTH(order_date) AS order_month,
ROUND(
SUM(
CASE
WHEN order_status='Delivered'
THEN 1
ELSE 0
END
) * 100 /
COUNT(*),
2
) AS fulfillment_rate
FROM orders
GROUP BY
YEAR(order_date),
MONTH(order_date)
ORDER BY
order_year,
order_month;

-- Orders By Quarter

SELECT
YEAR(order_date) AS order_year,
QUARTER(order_date) AS quarter_no,
COUNT(*) AS total_orders
FROM orders
GROUP BY
YEAR(order_date),
QUARTER(order_date)
ORDER BY
order_year,
quarter_no;

-- Revenue By Quarter

SELECT
YEAR(order_date) AS order_year,
QUARTER(order_date) AS quarter_no,
ROUND(SUM(total_order_value),2)
AS revenue
FROM orders
GROUP BY
YEAR(order_date),
QUARTER(order_date)
ORDER BY
order_year,
quarter_no;

-- Monthly Revenue Trend

SELECT
DATE_FORMAT(
order_date,
'%Y-%m'
) AS month_year,
ROUND(SUM(total_order_value),2)
AS revenue
FROM orders
GROUP BY month_year
ORDER BY month_year;

-- Monthly Order Trend

SELECT
DATE_FORMAT(
order_date,
'%Y-%m'
) AS month_year,
COUNT(*) AS total_orders
FROM orders
GROUP BY month_year
ORDER BY month_year;

-- Monthly Customer Trend

SELECT
DATE_FORMAT(
order_date,
'%Y-%m'
) AS month_year,
COUNT(DISTINCT customer_id)
AS active_customers
FROM orders
GROUP BY month_year
ORDER BY month_year;

-- Revenue By City And Month

SELECT
c.city,
DATE_FORMAT(
o.order_date,
'%Y-%m'
) AS month_year,
ROUND(SUM(o.total_order_value),2)
AS revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY
c.city,
month_year
ORDER BY
month_year;

-- Orders By City And Month

SELECT
c.city,
DATE_FORMAT(
o.order_date,
'%Y-%m'
) AS month_year,
COUNT(*) AS total_orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY
c.city,
month_year
ORDER BY
month_year;

-- Revenue By Category And Month

SELECT
p.category,
DATE_FORMAT(
o.order_date,
'%Y-%m'
) AS month_year,
ROUND(SUM(oi.item_value),2)
AS revenue
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
GROUP BY
p.category,
month_year
ORDER BY
month_year;

-- Top Revenue Month

SELECT
DATE_FORMAT(
order_date,
'%Y-%m'
) AS month_year,
ROUND(SUM(total_order_value),2)
AS revenue
FROM orders
GROUP BY month_year
ORDER BY revenue DESC
LIMIT 1;

-- Lowest Revenue Month

SELECT
DATE_FORMAT(
order_date,
'%Y-%m'
) AS month_year,
ROUND(SUM(total_order_value),2)
AS revenue
FROM orders
GROUP BY month_year
ORDER BY revenue ASC
LIMIT 1;

-- Top Order Month

SELECT
DATE_FORMAT(
order_date,
'%Y-%m'
) AS month_year,
COUNT(*) AS total_orders
FROM orders
GROUP BY month_year
ORDER BY total_orders DESC
LIMIT 1;

-- Lowest Order Month

SELECT
DATE_FORMAT(
order_date,
'%Y-%m'
) AS month_year,
COUNT(*) AS total_orders
FROM orders
GROUP BY month_year
ORDER BY total_orders ASC
LIMIT 1;
