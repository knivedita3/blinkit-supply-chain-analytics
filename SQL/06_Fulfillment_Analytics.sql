-- Order Status Distribution

SELECT
order_status,
COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- Fulfillment Rate

SELECT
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
FROM orders;

-- Partial Fulfillment Rate

SELECT
ROUND(
SUM(
CASE
WHEN order_status='Partially Fulfilled'
THEN 1
ELSE 0
END
) * 100 /
COUNT(*),
2
) AS partial_fulfillment_rate
FROM orders;

-- Item Status Distribution

SELECT
item_status,
COUNT(*) AS total_items
FROM order_items
GROUP BY item_status
ORDER BY total_items DESC;

-- Fulfillment Rate By City

SELECT
c.city,
ROUND(
SUM(
CASE
WHEN o.order_status='Delivered'
THEN 1
ELSE 0
END
) * 100 /
COUNT(*),
2
) AS fulfillment_rate
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.city
ORDER BY fulfillment_rate DESC;

-- Fulfillment Rate By Area

SELECT
c.area,
ROUND(
SUM(
CASE
WHEN o.order_status='Delivered'
THEN 1
ELSE 0
END
) * 100 /
COUNT(*),
2
) AS fulfillment_rate
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.area
ORDER BY fulfillment_rate DESC;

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

-- Most Frequently Out Of Stock Products

SELECT
p.product_name,
COUNT(*) AS stockouts
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
WHERE oi.item_status='Out Of Stock'
GROUP BY p.product_name
ORDER BY stockouts DESC
LIMIT 20;

-- Most Frequently Partially Fulfilled Products

SELECT
p.product_name,
COUNT(*) AS partial_fulfillments
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
WHERE oi.item_status='Partially Fulfilled'
GROUP BY p.product_name
ORDER BY partial_fulfillments DESC
LIMIT 20;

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

-- Stock Issues By Demand Tier

SELECT
i.demand_tier,
COUNT(*) AS stock_issues
FROM inventory i
JOIN order_items oi
ON i.product_id = oi.product_id
WHERE oi.item_status <> 'Fulfilled'
GROUP BY i.demand_tier
ORDER BY stock_issues DESC;

-- Revenue Lost Due To Out Of Stock

SELECT
ROUND(
SUM(item_value),
2
) AS lost_revenue
FROM order_items
WHERE item_status='Out Of Stock';

-- Revenue Impact Of Partial Fulfillment

SELECT
ROUND(
SUM(item_value),
2
) AS affected_revenue
FROM order_items
WHERE item_status='Partially Fulfilled';

-- Stock Issue Percentage

SELECT
ROUND(
COUNT(*) * 100 /
(
SELECT COUNT(*)
FROM order_items
),
2
) AS stock_issue_pct
FROM order_items
WHERE item_status <> 'Fulfilled';

-- Cities With Highest Stock Issues

SELECT
c.city,
COUNT(*) AS stock_issues
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
WHERE oi.item_status <> 'Fulfilled'
GROUP BY c.city
ORDER BY stock_issues DESC;

-- Areas With Highest Stock Issues

SELECT
c.area,
COUNT(*) AS stock_issues
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
WHERE oi.item_status <> 'Fulfilled'
GROUP BY c.area
ORDER BY stock_issues DESC;

-- Dark Stores With Highest Stock Issues

SELECT
o.dark_store_id,
COUNT(*) AS stock_issues
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
WHERE oi.item_status <> 'Fulfilled'
GROUP BY o.dark_store_id
ORDER BY stock_issues DESC;

-- Fulfilled vs Problem Orders

SELECT
CASE
WHEN order_status='Delivered'
THEN 'Successful'
ELSE 'Issue'
END AS order_type,
COUNT(*) AS total_orders
FROM orders
GROUP BY order_type;

-- Product Issue Contribution %

SELECT
p.product_name,
COUNT(*) AS issue_count,
ROUND(
COUNT(*) * 100 /
(
SELECT COUNT(*)
FROM order_items
WHERE item_status <> 'Fulfilled'
),
2
) AS issue_pct
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
WHERE oi.item_status <> 'Fulfilled'
GROUP BY p.product_name
ORDER BY issue_count DESC
LIMIT 20;
