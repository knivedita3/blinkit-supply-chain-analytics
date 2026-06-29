-- Top Products By Revenue

SELECT
    p.product_name,
    ROUND(SUM(oi.item_value),2) AS revenue
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_name
ORDER BY revenue DESC
LIMIT 10;

-- Top Products By Quantity Sold

SELECT
    p.product_name,
    SUM(oi.quantity) AS quantity_sold
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_name
ORDER BY quantity_sold DESC
LIMIT 10;

-- Bottom 10 Products By Revenue

SELECT
    p.product_name,
    ROUND(SUM(oi.item_value),2) AS revenue
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_name
ORDER BY revenue ASC
LIMIT 10;

-- Bottom Products By Quantity Sold

SELECT
p.product_name,
SUM(oi.quantity) AS quantity_sold
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_name
ORDER BY quantity_sold ASC
LIMIT 10;

-- Revenue By Category

SELECT
    p.category,
    ROUND(SUM(oi.item_value),2) AS revenue
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY revenue DESC;

-- Quantity Sold By Category

SELECT
p.category,
SUM(oi.quantity) AS quantity_sold
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY quantity_sold DESC;

-- Average Revenue Per Category

SELECT
p.category,
ROUND(AVG(oi.item_value),2) AS avg_revenue
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY avg_revenue DESC;

-- Revenue By Demand Tier

SELECT
    i.demand_tier,
    ROUND(SUM(oi.item_value),2) AS revenue
FROM inventory i
JOIN order_items oi
ON i.product_id = oi.product_id
GROUP BY i.demand_tier
ORDER BY revenue DESC;

-- Quantity Sold By Demand Tier

SELECT
i.demand_tier,
SUM(oi.quantity) AS quantity_sold
FROM inventory i
JOIN order_items oi
ON i.product_id = oi.product_id
GROUP BY i.demand_tier
ORDER BY quantity_sold DESC;

-- Average Item Value By Demand Tier

SELECT
i.demand_tier,
ROUND(AVG(oi.item_value),2) AS avg_item_value
FROM inventory i
JOIN order_items oi
ON i.product_id = oi.product_id
GROUP BY i.demand_tier
ORDER BY avg_item_value DESC;

-- Most Frequently Out Of Stock Products

SELECT
    p.product_name,
    COUNT(*) AS stockouts
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
WHERE oi.item_status = 'Out Of Stock'
GROUP BY p.product_name
ORDER BY stockouts DESC
LIMIT 10;

-- Most Frequently Partially Fulfilled Products

SELECT
p.product_name,
COUNT(*) AS partial_fulfillments
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
WHERE oi.item_status = 'Partially Fulfilled'
GROUP BY p.product_name
ORDER BY partial_fulfillments DESC
LIMIT 10;

-- Categories With Most Stock Issues

SELECT
p.category,
COUNT(*) AS stock_issues
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
WHERE oi.item_status <> 'Fulfilled'
GROUP BY p.category
ORDER BY stock_issues DESC;

-- Product Revenue Contribution Percentage

SELECT
p.product_name,
ROUND(SUM(oi.item_value),2) AS revenue,
ROUND(
SUM(oi.item_value)*100/
(
SELECT SUM(item_value)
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

-- Category Revenue Contribution Percentage

SELECT
p.category,
ROUND(SUM(oi.item_value),2) AS revenue,
ROUND(
SUM(oi.item_value)*100/
(
SELECT SUM(item_value)
FROM order_items
),
2
) AS revenue_pct
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY revenue DESC;

-- Product Revenue Per Unit Sold

SELECT
p.product_name,
ROUND(
SUM(oi.item_value) /
SUM(oi.quantity),
2
) AS revenue_per_unit
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_name
ORDER BY revenue_per_unit DESC
LIMIT 20;

-- Most Ordered Product

SELECT
p.product_name,
COUNT(DISTINCT oi.order_id) AS total_orders
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_name
ORDER BY total_orders DESC
LIMIT 10;

-- Most Ordered Category

SELECT
p.category,
COUNT(DISTINCT oi.order_id) AS total_orders
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY total_orders DESC;

-- Average Quantity Per Product

SELECT
p.product_name,
ROUND(AVG(oi.quantity),2) AS avg_quantity
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_name
ORDER BY avg_quantity DESC
LIMIT 20;