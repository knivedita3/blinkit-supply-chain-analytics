import pandas as pd
darkstores = pd.read_csv("data/Dark Stores CSV.csv",encoding = "latin1")
print(darkstores["Storge_Capacity"].describe())
darkstores.columns = [
    "dark_store_id",
    "city",
    "area",
    "pincode",
    "storage_capacity",
    "active_orders",
    "available_riders"
]
import random
active_orders = []

for capacity in darkstores["storage_capacity"]:

    if capacity == 2000:
        orders = random.randint(20, 60)

    elif capacity == 3500:
        orders = random.randint(50, 120)

    else:
        orders = random.randint(100, 200)

    active_orders.append(orders)

darkstores["active_orders"] = active_orders
available_riders = []

for orders in darkstores["active_orders"]:

    riders = round(orders / 6)

    available_riders.append(riders)

darkstores["available_riders"] = available_riders
print(
    darkstores[
        [
            "storage_capacity",
            "active_orders",
            "available_riders"
        ]
    ].head(20)
)
print(darkstores.groupby("storage_capacity")[[
    "active_orders",
    "available_riders"
]].mean())
darkstores.to_csv(
    "OUTPUT/clean_darkstores.csv",
    index=False
)

print("Clean dark stores file saved successfully!")
print(
    darkstores["area"].value_counts()
)
print(darkstores.columns)