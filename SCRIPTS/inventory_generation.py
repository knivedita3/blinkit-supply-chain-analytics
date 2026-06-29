import pandas as pd
import random

products = pd.read_csv("OUTPUT/clean_products.csv")
darkstores = pd.read_csv("OUTPUT/clean_darkstores.csv")

print(products.shape)
print(darkstores.shape)

high_demand = [
    "Cooking Essentials",
    "Dairy, Bread & Batter",
    "Beverages",
    "Fruits & Vegetables",
    "Meats, Fish & Eggs"
]

medium_demand = [
    "Munchies",
    "Biscuits",
    "Packaged Food",
    "Ice Cream & Desserts",
    "Personal Care"
]

low_demand = [
    "Chocolates & Candies",
    "Home & Cleaning",
    "Health & Hygiene",
    "Paan Corner"
]

def get_demand_tier(category):

    if category in high_demand:
        return "High"

    elif category in medium_demand:
        return "Medium"

    else:
        return "Low"


products["demand_tier"] = products["category"].apply(get_demand_tier)
print(products["demand_tier"].value_counts())

# INVENTORY GENERATION

inventory_records = []

for _, store in darkstores.iterrows():

    capacity = store["storage_capacity"]

    if capacity == 2000:
        num_products = random.randint(350, 500)

    elif capacity == 3500:
        num_products = random.randint(500, 700)

    else:
        num_products = random.randint(700, 1000)

    selected_products = products.sample(
        n=num_products
    )

    for _, product in selected_products.iterrows():

        if product["demand_tier"] == "High":

            stock_available = random.randint(80, 250)
            reorder_level = random.randint(20, 50)

        elif product["demand_tier"] == "Medium":

            stock_available = random.randint(40, 150)
            reorder_level = random.randint(10, 30)

        else:

            stock_available = random.randint(10, 80)
            reorder_level = random.randint(5, 20)

        if stock_available == 0:

            inventory_status = "Out Of Stock"

        elif stock_available <= reorder_level:

            inventory_status = "Low Stock"

        else:

            inventory_status = "Healthy"

        inventory_records.append(
            [
                store["dark_store_id"],
                product["product_id"],
                product["category"],
                product["demand_tier"],
                stock_available,
                reorder_level,
                inventory_status
            ]
        )


inventory = pd.DataFrame(

    inventory_records,

    columns=[
        "dark_store_id",
        "product_id",
        "category",
        "demand_tier",
        "stock_available",
        "reorder_level",
        "inventory_status"
    ]
)

inventory.insert(
    0,
    "inventory_id",
    [
        f"INV{str(i).zfill(6)}"
        for i in range(1, len(inventory) + 1)
    ]
)


low_stock_rows = inventory.sample(
    frac=0.08,
    random_state=42
).index

inventory.loc[
    low_stock_rows,
    "stock_available"
] = (
    inventory.loc[
        low_stock_rows,
        "reorder_level"
    ] - 1
)

inventory.loc[
    low_stock_rows,
    "inventory_status"
] = "Low Stock"


out_of_stock_rows = inventory.sample(
    frac=0.02,
    random_state=99
).index

inventory.loc[
    out_of_stock_rows,
    "stock_available"
] = 0

inventory.loc[
    out_of_stock_rows,
    "inventory_status"
] = "Out Of Stock"


print("\nInventory Shape")
print(inventory.shape)

print("\nInventory Status Distribution")
print(
    inventory["inventory_status"].value_counts()
)

print("\nDemand Tier Distribution")
print(
    inventory["demand_tier"].value_counts()
)

print("\nSample Records")
print(inventory.head())

inventory.to_csv(
    "OUTPUT/inventory.csv",
    index=False
)

print("\nInventory file saved successfully!")
print(inventory.columns)