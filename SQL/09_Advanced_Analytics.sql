-- Top 20 Customers By Revenue

SELECT
c.customer_id,
c.customer_name,
ROUND(SUM(o.total_order_value),2) AS revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY
c.customer_id,
c.customer_name
ORDER BY revenue DESC
LIMIT 20;

-- Customer Lifetime Value

SELECT
c.customer_id,
c.customer_name,
COUNT(o.order_id) AS total_orders,
ROUND(SUM(o.total_order_value),2) AS lifetime_value
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY
c.customer_id,
c.customer_name
ORDER BY lifetime_value DESC;

-- Average Revenue Per Customer

SELECT
ROUND(
SUM(total_order_value)
/
COUNT(DISTINCT customer_id),
2
) AS revenue_per_customer
FROM orders;

-- Average Orders Per Customer

SELECT
ROUND(
COUNT(order_id)
/
COUNT(DISTINCT customer_id),
2
) AS orders_per_customer
FROM orders;

-- High Value Customers

SELECT
c.customer_id,
c.customer_name,
ROUND(SUM(o.total_order_value),2) AS revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY
c.customer_id,
c.customer_name
HAVING revenue > 50000
ORDER BY revenue DESC;

-- Customers With More Than Average Orders

SELECT
c.customer_id,
c.customer_name,
COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY
c.customer_id,
c.customer_name
HAVING total_orders >
(
SELECT
AVG(order_count)
FROM
(
SELECT
COUNT(*) AS order_count
FROM orders
GROUP BY customer_id
) x
)
ORDER BY total_orders DESC;

-- Top Revenue Cities

SELECT
c.city,
ROUND(SUM(o.total_order_value),2) AS revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.city
ORDER BY revenue DESC;

-- Revenue Contribution By City

SELECT
c.city,
ROUND(
SUM(o.total_order_value) * 100 /
(
SELECT
SUM(total_order_value)
FROM orders
),
2
) AS revenue_pct
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.city
ORDER BY revenue_pct DESC;

-- Top 20 Products By Revenue Contribution

SELECT
p.product_name,
ROUND(SUM(oi.item_value),2) AS revenue,
ROUND(
SUM(oi.item_value) * 100 /
(
SELECT
SUM(item_value)
FROM order_items
),
2
) AS revenue_pct
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_name
ORDER BY revenue DESC
LIMIT 20;

-- Products Generating Above Average Revenue

SELECT
p.product_name,
ROUND(SUM(oi.item_value),2) AS revenue
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_name
HAVING revenue >
(
SELECT
AVG(product_revenue)
FROM
(
SELECT
SUM(item_value) AS product_revenue
FROM order_items
GROUP BY product_id
) x
)
ORDER BY revenue DESC;

-- Top Categories By Revenue Share

SELECT
p.category,
ROUND(SUM(oi.item_value),2) AS revenue,
ROUND(
SUM(oi.item_value) * 100 /
(
SELECT
SUM(item_value)
FROM order_items
),
2
) AS revenue_pct
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY revenue DESC;

-- Revenue Per Order By City

SELECT
c.city,
ROUND(
SUM(o.total_order_value)
/
COUNT(o.order_id),
2
) AS revenue_per_order
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.city
ORDER BY revenue_per_order DESC;

-- Store Efficiency Score

SELECT
d.dark_store_id,
ROUND(
SUM(o.total_order_value)
/
d.available_riders,
2
) AS efficiency_score
FROM darkstores d
JOIN orders o
ON d.dark_store_id = o.dark_store_id
GROUP BY
d.dark_store_id,
d.available_riders
ORDER BY efficiency_score DESC;

-- Revenue Per Rider

SELECT
d.dark_store_id,
ROUND(
SUM(o.total_order_value)
/
d.available_riders,
2
) AS revenue_per_rider
FROM darkstores d
JOIN orders o
ON d.dark_store_id = o.dark_store_id
GROUP BY
d.dark_store_id,
d.available_riders
ORDER BY revenue_per_rider DESC;

-- Orders Per Rider

SELECT
d.dark_store_id,
ROUND(
COUNT(o.order_id)
/
d.available_riders,
2
) AS orders_per_rider
FROM darkstores d
JOIN orders o
ON d.dark_store_id = o.dark_store_id
GROUP BY
d.dark_store_id,
d.available_riders
ORDER BY orders_per_rider DESC;

-- Cities Ranked By Revenue

SELECT
c.city,
ROUND(SUM(o.total_order_value),2) AS revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.city
ORDER BY revenue DESC;

-- Areas Ranked By Revenue

SELECT
c.area,
ROUND(SUM(o.total_order_value),2) AS revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.area
ORDER BY revenue DESC;

-- Dark Stores Ranked By Revenue

SELECT
dark_store_id,
ROUND(SUM(total_order_value),2) AS revenue
FROM orders
GROUP BY dark_store_id
ORDER BY revenue DESC;

-- Top Revenue Month

SELECT
DATE_FORMAT(order_date,'%Y-%m')
AS month_year,
ROUND(SUM(total_order_value),2)
AS revenue
FROM orders
GROUP BY month_year
ORDER BY revenue DESC
LIMIT 10;

-- Revenue Concentration By Store

SELECT
dark_store_id,
ROUND(
SUM(total_order_value) * 100 /
(
SELECT
SUM(total_order_value)
FROM orders
),
2
) AS revenue_pct
FROM orders
GROUP BY dark_store_id
ORDER BY revenue_pct DESC;

-- Revenue Concentration By Customer

SELECT
customer_id,
ROUND(
SUM(total_order_value) * 100 /
(
SELECT
SUM(total_order_value)
FROM orders
),
2
) AS revenue_pct
FROM orders
GROUP BY customer_id
ORDER BY revenue_pct DESC;
