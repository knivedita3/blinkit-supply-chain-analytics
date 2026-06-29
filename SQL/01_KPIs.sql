-- KPI 1 : Total Revenue

SELECT
ROUND(SUM(total_order_value),2)
AS total_revenue
FROM orders;

-- KPI 2 : Total Orders

SELECT
COUNT(*) AS total_orders
FROM orders;

-- KPI 3 : Total Customers

SELECT
COUNT(*) AS total_customers
FROM customers;

-- KPI 4 : Average Order Value

SELECT
ROUND(AVG(total_order_value),2)
AS avg_order_value
FROM orders;

-- KPI 5 : Highest Order Value

SELECT
MAX(total_order_value)
AS highest_order_value
FROM orders;

-- KPI 6 : Lowest Order Value

SELECT
MIN(total_order_value)
AS lowest_order_value
FROM orders;

-- KPI 7 : Average Delivery Time

SELECT
ROUND(AVG(delivery_time_mins),2)
AS avg_delivery_time
FROM orders;

-- KPI 8 : Delivered Orders

SELECT
COUNT(*) AS delivered_orders
FROM orders
WHERE order_status = 'Delivered';

-- KPI 9 : Fulfillment Rate

SELECT
ROUND(
COUNT(
CASE
WHEN order_status='Delivered'
THEN 1
END
)*100.0
/
COUNT(*)
,2)
AS fulfillment_rate
FROM orders;

-- KPI 10 : Partial Fulfillment Rate

SELECT
ROUND(
COUNT(
CASE
WHEN order_status='Partially Fulfilled'
THEN 1
END
)*100.0
/
COUNT(*)
,2)
AS partial_fulfillment_rate
FROM orders;

-- KPI 11 : Total Quantity Sold

SELECT
SUM(quantity)
AS total_quantity_sold
FROM order_items;

-- KPI 12 : Average Basket Size

SELECT
ROUND(
COUNT(*) * 1.0
/
COUNT(DISTINCT order_id)
,2)
AS avg_basket_size
FROM order_items;