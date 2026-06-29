import random
import pandas as pd 
customers = pd.read_csv("OUTPUT/clean_customers.csv")
products = pd.read_csv("OUTPUT/clean_products.csv")
darkstores = pd.read_csv("OUTPUT/clean_darkstores.csv")
inventory = pd.read_csv("OUTPUT/inventory.csv")
order_items = pd.read_csv("OUTPUT/order_items.csv")
orders = pd.read_csv("OUTPUT/orders.csv")

print(orders.shape)
print(order_items.shape)

print(
    orders["order_status"]
    .value_counts()
)

print(
    orders["total_order_value"]
    .describe()
)

print(
    order_items["quantity"]
    .value_counts()
)

print(
    orders["dark_store_id"]
    .nunique()
)

print(
    orders["customer_id"]
    .nunique()
)

print(
    order_items["product_id"]
    .nunique()
)