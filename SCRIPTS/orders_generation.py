import pandas as pd
import random
from datetime import datetime, timedelta

# =====================================
# LOAD FILES
# =====================================

customers = pd.read_csv("OUTPUT/clean_customers.csv")
products = pd.read_csv("OUTPUT/clean_products.csv")
darkstores = pd.read_csv("OUTPUT/clean_darkstores.csv")
inventory = pd.read_csv("OUTPUT/inventory.csv")

customers["signup_date"] = pd.to_datetime(
    customers["signup_date"]
)

# =====================================
# AREA MAPPING
# =====================================

area_mapping = {

    "Andheri": ["Andheri", "Bandra"],
    "Bandra": ["Bandra", "Andheri"],
    "Powai": ["Powai", "Andheri"],

    "Whitefield": ["Whitefield", "Indiranagar"],
    "Indiranagar": ["Indiranagar", "Whitefield"],
    "Koramangala": ["Koramangala", "Indiranagar"],

    "Rohini": ["Rohini", "Dwarka"],
    "Dwarka": ["Dwarka", "Rohini"],
    "Saket": ["Saket", "Dwarka"],

    "Hitech City": ["Madhapur", "Gachibowli"],
    "Gachibowli": ["Gachibowli", "Madhapur"],
    "Banjara Hills": ["Jubilee Hills", "Madhapur"],

    "Salt Lake": ["Salt Lake", "New Town"],
    "New Town": ["New Town", "Salt Lake"],
    "Ballygunge": ["Park Street", "Salt Lake"]

}

# =====================================
# HELPER FUNCTIONS
# =====================================

def get_item_status(stock, quantity):

    if stock == 0:
        return "Out Of Stock"

    elif stock < quantity:
        return "Partially Fulfilled"

    else:
        return "Fulfilled"


total_orders = 10000

orders_2024 = int(total_orders * 0.20)
orders_2025 = int(total_orders * 0.35)


def generate_order_date(order_num):

    if order_num <= orders_2024:

        start_date = datetime(2024, 1, 1)
        end_date = datetime(2024, 12, 31)

    elif order_num <= (
        orders_2024 + orders_2025
    ):

        start_date = datetime(2025, 1, 1)
        end_date = datetime(2025, 12, 31)

    else:

        start_date = datetime(2026, 1, 1)
        end_date = datetime(2026, 6, 30)

    days_between = (
        end_date - start_date
    ).days

    random_days = random.randint(
        0,
        days_between
    )

    return (
        start_date
        + timedelta(days=random_days)
    )


# =====================================
# RECORD LISTS
# =====================================

orders_records = []

order_items_records = []

# =====================================
# MAIN LOOP
# =====================================

for order_num in range(
    1,
    total_orders + 1
):

    order_id = (
        f"ORD{str(order_num).zfill(6)}"
    )

    order_date = (
        generate_order_date(order_num)
    )

    eligible_customers = customers[
        customers["signup_date"]
        <=
        order_date
    ]

    customer = (
        eligible_customers
        .sample(n=1)
        .iloc[0]
    )

    customer_area = customer["area"]

    nearby_areas = area_mapping[
        customer_area
    ]

    eligible_stores = darkstores[
        darkstores["area"].isin(
            nearby_areas
        )
    ].copy()

    eligible_stores["store_score"] = (

        eligible_stores["available_riders"]

        /

        eligible_stores["active_orders"]

    )

    selected_store = (
        eligible_stores.loc[
            eligible_stores[
                "store_score"
            ].idxmax()
        ]
    )

    store_inventory = inventory[
        inventory["dark_store_id"]
        ==
        selected_store["dark_store_id"]
    ]

    high_products = store_inventory[
        store_inventory["demand_tier"]
        == "High"
    ]

    medium_products = store_inventory[
        store_inventory["demand_tier"]
        == "Medium"
    ]

    low_products = store_inventory[
        store_inventory["demand_tier"]
        == "Low"
    ]

    cart_size = random.randint(
        3,
        8
    )

    high_count = round(
        cart_size * 0.6
    )

    medium_count = round(
        cart_size * 0.3
    )

    low_count = (
        cart_size
        - high_count
        - medium_count
    )

    high_cart = high_products.sample(
        n=min(
            high_count,
            len(high_products)
        )
    )

    medium_cart = medium_products.sample(
        n=min(
            medium_count,
            len(medium_products)
        )
    )

    low_cart = low_products.sample(
        n=min(
            low_count,
            len(low_products)
        )
    )

    cart_products = pd.concat(
        [
            high_cart,
            medium_cart,
            low_cart
        ]
    ).copy()

    cart_products["quantity"] = [random.choices([1,2,3,4],weights=[50,30,15,5])[0]

        

        for _ in range(
            len(cart_products)
        )

    ]

    cart_products["item_status"] = (

        cart_products.apply(

            lambda row:

            get_item_status(

                row["stock_available"],

                row["quantity"]

            ),

            axis=1

        )

    )

    statuses = (
        cart_products[
            "item_status"
        ].tolist()
    )

    if all(
        status == "Fulfilled"
        for status in statuses
    ):

        order_status = "Delivered"

    elif all(
        status == "Out Of Stock"
        for status in statuses
    ):

        order_status = "Cancelled"

    else:

        order_status = (
            "Partially Fulfilled"
        )

    # ==========================
    # DELIVERY TIME
    # ==========================

    delivery_time = random.randint(
        10,
        20
    )

    if (
        selected_store[
            "active_orders"
        ]
        > 150
    ):

        delivery_time += random.randint(
            10,
            15
        )

    elif (
        selected_store[
            "active_orders"
        ]
        > 100
    ):

        delivery_time += random.randint(
            5,
            10
        )

    # ==========================
    # ORDER VALUE
    # ==========================

    total_order_value = 0

    for _, item in cart_products.iterrows():

        product_info = products[
            products["product_id"]
            ==
            item["product_id"]
        ].iloc[0]

        unit_price = round(product_info["selling_price"] / 100,2)
    


        item_value = (
            unit_price
            *
            item["quantity"]
        )

        total_order_value += item_value

        order_items_records.append(

            [

                order_id,

                item["product_id"],

                item["quantity"],

                unit_price,

                item_value,

                item["item_status"]

            ]

        )

    orders_records.append(

        [

            order_id,

            order_date,

            customer["customer_id"],

            selected_store[
                "dark_store_id"
            ],

            order_status,

            delivery_time,

            total_order_value

        ]

    )

# =====================================
# DATAFRAMES
# =====================================

orders_df = pd.DataFrame(

    orders_records,

    columns=[

        "order_id",

        "order_date",

        "customer_id",

        "dark_store_id",

        "order_status",

        "delivery_time_mins",

        "total_order_value"

    ]

)

order_items_df = pd.DataFrame(

    order_items_records,

    columns=[

        "order_id",

        "product_id",

        "quantity",

        "unit_price",

        "item_value",

        "item_status"

    ]

)

# =====================================
# SAVE FILES
# =====================================

orders_df.to_csv(
    "OUTPUT/orders.csv",
    index=False
)

order_items_df.to_csv(
    "OUTPUT/order_items.csv",
    index=False
)

print("\nOrders Shape")
print(orders_df.shape)

print("\nOrder Items Shape")
print(order_items_df.shape)

print("\nOrders Sample")
print(orders_df.head())

print("\nOrder Items Sample")
print(order_items_df.head())

print("\nFiles Saved Successfully!")
print(
    orders_df["total_order_value"].describe()
)
print(order_items_df["quantity"].value_counts())
print(orders_df.shape)
print(order_items_df.shape)

print(
    orders_df["order_status"]
    .value_counts()
)

print(
    orders_df["total_order_value"]
    .describe()
)

print(
    order_items_df["quantity"]
    .value_counts(normalize=True)
    * 100
)
orders_df.to_csv(
    "OUTPUT/orders.csv",
    index=False
)
orders_df["order_date"] = pd.to_datetime(
    orders_df["order_date"]
)
order_items_df.to_csv(
    "OUTPUT/order_items.csv",
    index=False
)
print(orders_df.shape)
print(order_items_df.shape)