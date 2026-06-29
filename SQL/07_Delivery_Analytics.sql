-- Average Delivery Time

SELECT
ROUND(AVG(delivery_time_mins),2)
AS avg_delivery_time
FROM orders;

-- Fastest Dark Stores

SELECT
dark_store_id,
ROUND(AVG(delivery_time_mins),2)
AS avg_delivery_time
FROM orders
GROUP BY dark_store_id
ORDER BY avg_delivery_time ASC
LIMIT 10;

-- Slowest Dark Stores

SELECT
dark_store_id,
ROUND(AVG(delivery_time_mins),2)
AS avg_delivery_time
FROM orders
GROUP BY dark_store_id
ORDER BY avg_delivery_time DESC
LIMIT 10;

-- Average Delivery Time By City

SELECT
c.city,
ROUND(AVG(o.delivery_time_mins),2)
AS avg_delivery_time
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.city
ORDER BY avg_delivery_time DESC;

-- Average Delivery Time By Area

SELECT
c.area,
ROUND(AVG(o.delivery_time_mins),2)
AS avg_delivery_time
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.area
ORDER BY avg_delivery_time DESC;

-- Average Delivery Time By Dark Store

SELECT
dark_store_id,
ROUND(AVG(delivery_time_mins),2)
AS avg_delivery_time
FROM orders
GROUP BY dark_store_id
ORDER BY avg_delivery_time DESC;

-- Delivery Time By Order Status

SELECT
order_status,
ROUND(AVG(delivery_time_mins),2)
AS avg_delivery_time
FROM orders
GROUP BY order_status;

-- Orders Delivered Under 15 Minutes

SELECT
COUNT(*) AS orders_under_15_mins
FROM orders
WHERE delivery_time_mins < 15;

-- Orders Delivered Under 20 Minutes

SELECT
COUNT(*) AS orders_under_20_mins
FROM orders
WHERE delivery_time_mins < 20;

-- Orders Delivered Above 25 Minutes

SELECT
COUNT(*) AS delayed_orders
FROM orders
WHERE delivery_time_mins > 25;

-- Delivery SLA Compliance Percentage

SELECT
ROUND(
COUNT(*) * 100 /
(
SELECT COUNT(*)
FROM orders
),
2
) AS sla_compliance_pct
FROM orders
WHERE delivery_time_mins <= 20;

-- Delivery Delay Percentage

SELECT
ROUND(
COUNT(*) * 100 /
(
SELECT COUNT(*)
FROM orders
),
2
) AS delayed_order_pct
FROM orders
WHERE delivery_time_mins > 20;

-- Active Orders Vs Delivery Time

SELECT
d.dark_store_id,
d.active_orders,
ROUND(AVG(o.delivery_time_mins),2)
AS avg_delivery_time
FROM darkstores d
JOIN orders o
ON d.dark_store_id = o.dark_store_id
GROUP BY d.dark_store_id,
d.active_orders
ORDER BY avg_delivery_time DESC;

-- Available Riders Vs Delivery Time

SELECT
d.dark_store_id,
d.available_riders,
ROUND(AVG(o.delivery_time_mins),2)
AS avg_delivery_time
FROM darkstores d
JOIN orders o
ON d.dark_store_id = o.dark_store_id
GROUP BY d.dark_store_id,
d.available_riders
ORDER BY avg_delivery_time DESC;

-- Storage Capacity Vs Delivery Time

SELECT
d.storage_capacity,
ROUND(AVG(o.delivery_time_mins),2)
AS avg_delivery_time
FROM darkstores d
JOIN orders o
ON d.dark_store_id = o.dark_store_id
GROUP BY d.storage_capacity
ORDER BY avg_delivery_time DESC;

-- Delivery Time Distribution

SELECT
CASE
WHEN delivery_time_mins <= 15 THEN '0-15 Mins'
WHEN delivery_time_mins <= 20 THEN '16-20 Mins'
WHEN delivery_time_mins <= 25 THEN '21-25 Mins'
ELSE '25+ Mins'
END AS delivery_bucket,
COUNT(*) AS total_orders
FROM orders
GROUP BY delivery_bucket
ORDER BY total_orders DESC;

-- Revenue By Delivery Bucket

SELECT
CASE
WHEN delivery_time_mins <= 15 THEN '0-15 Mins'
WHEN delivery_time_mins <= 20 THEN '16-20 Mins'
WHEN delivery_time_mins <= 25 THEN '21-25 Mins'
ELSE '25+ Mins'
END AS delivery_bucket,
ROUND(SUM(total_order_value),2)
AS revenue
FROM orders
GROUP BY delivery_bucket
ORDER BY revenue DESC;

-- Top 10 Fastest Performing Stores

SELECT
dark_store_id,
COUNT(*) AS total_orders,
ROUND(AVG(delivery_time_mins),2)
AS avg_delivery_time
FROM orders
GROUP BY dark_store_id
ORDER BY avg_delivery_time ASC
LIMIT 10;

-- Top 10 Slowest Performing Stores

SELECT
dark_store_id,
COUNT(*) AS total_orders,
ROUND(AVG(delivery_time_mins),2)
AS avg_delivery_time
FROM orders
GROUP BY dark_store_id
ORDER BY avg_delivery_time DESC
LIMIT 10;

-- Delivery Time Contribution By Store

SELECT
dark_store_id,
ROUND(
AVG(delivery_time_mins) * 100 /
(
SELECT AVG(delivery_time_mins)
FROM orders
),
2
) AS relative_delivery_index
FROM orders
GROUP BY dark_store_id
ORDER BY relative_delivery_index DESC;
