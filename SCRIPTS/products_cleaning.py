import pandas as pd

products = pd.read_csv(
    "data/Products Final CSV.csv",
    encoding="latin1"
)

products.columns = [
    "category",
    "product_id",
    "product_name",
    "mrp",
    "discount_percent",
    "available_quantity",
    "selling_price",
    "weight_gms",
    "out_of_stock",
    "discount_amt",
    "stock_status"
]

#removing one row with 0 mrp.
print(products.columns)
print("Before:", products.shape)

clean_products = products.copy()
products = products[
    ~(
        (products["mrp"] == 0)
        & (products["selling_price"] == 0)
    )
]

print("After:", products.shape)
clean_products["mrp_rupees"] = clean_products["mrp"] / 100

clean_products["selling_price_rupees"] = (
    clean_products["selling_price"] / 100
)

clean_products["discount_amt_rupees"] = (
    clean_products["discount_amt"] / 100
)
clean_products.to_csv(
    "OUTPUT/clean_products.csv",
    index=False
)
print(products.columns)