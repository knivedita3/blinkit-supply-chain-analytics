-- Orders By Dark Store

SELECT
dark_store_id,
COUNT(*) AS total_orders
FROM orders
GROUP BY dark_store_id
ORDER BY total_orders DESC;

-- Revenue By Dark Store

SELECT
dark_store_id,
ROUND(SUM(total_order_value),2) AS revenue
FROM orders
GROUP BY dark_store_id
ORDER BY revenue DESC;

-- Average Order Value By Dark Store

SELECT
dark_store_id,
ROUND(AVG(total_order_value),2) AS avg_order_value
FROM orders
GROUP BY dark_store_id
ORDER BY avg_order_value DESC;

-- Average Delivery Time By Dark Store

SELECT
dark_store_id,
ROUND(AVG(delivery_time_mins),2)
AS avg_delivery_time
FROM orders
GROUP BY dark_store_id
ORDER BY avg_delivery_time DESC;

-- Revenue By Area

SELECT
d.area,
ROUND(SUM(o.total_order_value),2)
AS revenue
FROM darkstores d
JOIN orders o
ON d.dark_store_id = o.dark_store_id
GROUP BY d.area
ORDER BY revenue DESC;

-- Orders By Area

SELECT
d.area,
COUNT(*) AS total_orders
FROM darkstores d
JOIN orders o
ON d.dark_store_id = o.dark_store_id
GROUP BY d.area
ORDER BY total_orders DESC;

-- Revenue By City

SELECT
d.city,
ROUND(SUM(o.total_order_value),2)
AS revenue
FROM darkstores d
JOIN orders o
ON d.dark_store_id = o.dark_store_id
GROUP BY d.city
ORDER BY revenue DESC;

-- Orders By City

SELECT
d.city,
COUNT(*) AS total_orders
FROM darkstores d
JOIN orders o
ON d.dark_store_id = o.dark_store_id
GROUP BY d.city
ORDER BY total_orders DESC;

-- Fulfillment Rate By Dark Store

SELECT
dark_store_id,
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
GROUP BY dark_store_id
ORDER BY fulfillment_rate DESC;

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
GROUP BY d.dark_store_id,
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
GROUP BY d.dark_store_id,
d.available_riders
ORDER BY orders_per_rider DESC;

-- Revenue By Storage Capacity

SELECT
d.storage_capacity,
ROUND(SUM(o.total_order_value),2)
AS revenue
FROM darkstores d
JOIN orders o
ON d.dark_store_id = o.dark_store_id
GROUP BY d.storage_capacity
ORDER BY revenue DESC;

-- Orders By Storage Capacity

SELECT
d.storage_capacity,
COUNT(*) AS total_orders
FROM darkstores d
JOIN orders o
ON d.dark_store_id = o.dark_store_id
GROUP BY d.storage_capacity
ORDER BY total_orders DESC;

-- Active Orders Vs Revenue

SELECT
d.dark_store_id,
d.active_orders,
ROUND(SUM(o.total_order_value),2)
AS revenue
FROM darkstores d
JOIN orders o
ON d.dark_store_id = o.dark_store_id
GROUP BY d.dark_store_id,
d.active_orders
ORDER BY revenue DESC;

-- Available Riders Vs Revenue

SELECT
d.dark_store_id,
d.available_riders,
ROUND(SUM(o.total_order_value),2)
AS revenue
FROM darkstores d
JOIN orders o
ON d.dark_store_id = o.dark_store_id
GROUP BY d.dark_store_id,
d.available_riders
ORDER BY revenue DESC;

-- Top 10 Performing Dark Stores

SELECT
dark_store_id,
ROUND(SUM(total_order_value),2)
AS revenue
FROM orders
GROUP BY dark_store_id
ORDER BY revenue DESC
LIMIT 10;

-- Bottom 10 Performing Dark Stores

SELECT
dark_store_id,
ROUND(SUM(total_order_value),2)
AS revenue
FROM orders
GROUP BY dark_store_id
ORDER BY revenue ASC
LIMIT 10;

-- Dark Store Efficiency Score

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
GROUP BY d.dark_store_id,
d.available_riders
ORDER BY efficiency_score DESC;

-- Revenue Contribution By Store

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

-- Order Contribution By Store

SELECT
dark_store_id,
ROUND(
COUNT(*) * 100 /
(
SELECT
COUNT(*)
FROM orders
),
2
) AS order_pct
FROM orders
GROUP BY dark_store_id
ORDER BY order_pct DESC;
