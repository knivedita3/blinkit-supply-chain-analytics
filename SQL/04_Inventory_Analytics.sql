-- Inventory By Category

SELECT
category,
COUNT(*) AS total_products
FROM inventory
GROUP BY category
ORDER BY total_products DESC;

-- Inventory By Demand Tier

SELECT
demand_tier,
COUNT(*) AS total_products
FROM inventory
GROUP BY demand_tier
ORDER BY total_products DESC;

-- Inventory Status Distribution

SELECT
inventory_status,
COUNT(*) AS total_products
FROM inventory
GROUP BY inventory_status
ORDER BY total_products DESC;

-- Low Stock Products

SELECT
product_id,
stock_available,
reorder_level
FROM inventory
WHERE stock_available <= reorder_level
ORDER BY stock_available ASC;

-- Out Of Stock Products

SELECT
product_id,
stock_available
FROM inventory
WHERE stock_available = 0;

-- Inventory By Dark Store

SELECT
dark_store_id,
COUNT(*) AS total_products
FROM inventory
GROUP BY dark_store_id
ORDER BY total_products DESC;

-- Average Inventory Per Store

SELECT
dark_store_id,
ROUND(AVG(stock_available),2) AS avg_stock
FROM inventory
GROUP BY dark_store_id
ORDER BY avg_stock DESC;

-- Total Inventory Per Store

SELECT
dark_store_id,
SUM(stock_available) AS total_stock
FROM inventory
GROUP BY dark_store_id
ORDER BY total_stock DESC;

-- High Demand Products Inventory

SELECT
COUNT(*) AS total_high_demand_products
FROM inventory
WHERE demand_tier = 'High';

-- Medium Demand Products Inventory

SELECT
COUNT(*) AS total_medium_demand_products
FROM inventory
WHERE demand_tier = 'Medium';

-- Low Demand Products Inventory

SELECT
COUNT(*) AS total_low_demand_products
FROM inventory
WHERE demand_tier = 'Low';

-- Stores With Most Low Stock Products

SELECT
dark_store_id,
COUNT(*) AS low_stock_products
FROM inventory
WHERE stock_available <= reorder_level
GROUP BY dark_store_id
ORDER BY low_stock_products DESC;

-- Stores With Most Healthy Inventory

SELECT
dark_store_id,
COUNT(*) AS healthy_products
FROM inventory
WHERE inventory_status = 'Healthy'
GROUP BY dark_store_id
ORDER BY healthy_products DESC;

-- Inventory Value By Store

SELECT
i.dark_store_id,
ROUND(
SUM(
p.selling_price *
i.stock_available
) / 100,
2
) AS inventory_value
FROM inventory i
JOIN products p
ON i.product_id = p.product_id
GROUP BY i.dark_store_id
ORDER BY inventory_value DESC;

-- Inventory Value By Category

SELECT
p.category,
ROUND(
SUM(
p.selling_price *
i.stock_available
) / 100,
2
) AS inventory_value
FROM inventory i
JOIN products p
ON i.product_id = p.product_id
GROUP BY p.category
ORDER BY inventory_value DESC;

-- Reorder Risk Products

SELECT
product_id,
stock_available,
reorder_level
FROM inventory
WHERE stock_available <= reorder_level
ORDER BY
(stock_available - reorder_level);

-- Reorder Risk By Demand Tier

SELECT
demand_tier,
COUNT(*) AS risk_products
FROM inventory
WHERE stock_available <= reorder_level
GROUP BY demand_tier
ORDER BY risk_products DESC;

-- Average Reorder Level By Category

SELECT
category,
ROUND(AVG(reorder_level),2)
AS avg_reorder_level
FROM inventory
GROUP BY category
ORDER BY avg_reorder_level DESC;

-- Inventory Concentration By Category

SELECT
category,
ROUND(
SUM(stock_available) * 100 /
(
SELECT
SUM(stock_available)
FROM inventory
),
2
) AS inventory_pct
FROM inventory
GROUP BY category
ORDER BY inventory_pct DESC;

-- Inventory Concentration By Store

SELECT
dark_store_id,
ROUND(
SUM(stock_available) * 100 /
(
SELECT
SUM(stock_available)
FROM inventory
),
2
) AS inventory_pct
FROM inventory
GROUP BY dark_store_id
ORDER BY inventory_pct DESC;
