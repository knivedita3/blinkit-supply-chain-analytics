-- Customers By City

SELECT
    city,
    COUNT(*) AS total_customers
FROM customers
GROUP BY city
ORDER BY total_customers DESC;

-- Customers By Area

SELECT
    area,
    COUNT(*) AS total_customers
FROM customers
GROUP BY area
ORDER BY total_customers DESC;

-- Orders By City

SELECT
    c.city,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.city
ORDER BY total_orders DESC;

-- Orders By Area

SELECT
    c.area,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.area
ORDER BY total_orders DESC;

-- Revenue By City

SELECT
    c.city,
    ROUND(SUM(o.total_order_value),2) AS revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.city
ORDER BY revenue DESC;

-- Revenue By Area

SELECT
    c.area,
    ROUND(SUM(o.total_order_value),2) AS revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.area
ORDER BY revenue DESC;

-- Top Customers By Revenue

SELECT
    c.customer_id,
    c.customer_name,
    ROUND(SUM(o.total_order_value),2) AS revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id,
         c.customer_name
ORDER BY revenue DESC
LIMIT 10;

-- Top Customers By Order Count

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id,
         c.customer_name
ORDER BY total_orders DESC
LIMIT 10;

-- Average Order Value By City

SELECT
    c.city,
    ROUND(AVG(o.total_order_value),2)
    AS avg_order_value
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.city
ORDER BY avg_order_value DESC;

-- Average Order Value By Area

SELECT
    c.area,
    ROUND(AVG(o.total_order_value),2)
    AS avg_order_value
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.area
ORDER BY avg_order_value DESC;

-- Customers With More Than 30 Orders

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id,
         c.customer_name
HAVING total_orders > 30
ORDER BY total_orders DESC;

-- Revenue Per Customer

SELECT
    ROUND(
    SUM(o.total_order_value)
    /
    COUNT(DISTINCT c.customer_id)
    ,2)
    AS revenue_per_customer
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id;