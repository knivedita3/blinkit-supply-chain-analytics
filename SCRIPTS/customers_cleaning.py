import pandas as pd
customers = pd.read_csv("data/Customers CSV.csv",encoding = "latin1")
print(customers.head())
print(customers.shape)
print(customers.columns)
print(customers.info())
print(customers.describe())
print(customers["City"].value_counts())
import random
first_names = [
    "Rahul", "Priya", "Arjun", "Sneha", "Amit",
    "Neha", "Rohit", "Ananya", "Karan", "Pooja",
    "Vikram", "Nisha", "Aditya", "Kavya", "Rohan",
    "Aisha", "Manish", "Divya", "Akash", "Meera"
]

last_names = [
    "Sharma", "Patel", "Gupta", "Singh", "Das",
    "Roy", "Verma", "Nair", "Reddy", "Mehta",
    "Chatterjee", "Banerjee", "Mukherjee", "Iyer", "Khanna",
    "Agarwal", "Bose", "Yadav", "Kapoor", "Joshi"
]
customers["Customer_Name"] = [
    random.choice(first_names) + " " + random.choice(last_names)
    for _ in range(len(customers))
]

print(customers["Customer_Name"].head())
city_areas = {
    "Mumbai": ["Andheri", "Bandra", "Powai"],
    "Bangalore": ["Indiranagar", "Koramangala", "Whitefield"],
    "Delhi": ["Saket", "Rohini", "Dwarka"],
    "Hyderabad": ["Gachibowli", "Hitech City", "Banjara Hills"],
    "Kolkata": ["Salt Lake", "New Town", "Ballygunge"]
}

customers["Area"] = [
    random.choice(city_areas[city])
    for city in customers["City"]
]

print(customers[["City", "Area"]].head(20))
area_pincode = {
    "Andheri": 400053,
    "Bandra": 400050,
    "Powai": 400076,

    "Indiranagar": 560038,
    "Koramangala": 560034,
    "Whitefield": 560066,

    "Saket": 110017,
    "Rohini": 110085,
    "Dwarka": 110075,

    "Gachibowli": 500032,
    "Hitech City": 500081,
    "Banjara Hills": 500034,

    "Salt Lake": 700091,
    "New Town": 700156,
    "Ballygunge": 700019
}
customers["Pincode"] = [
    area_pincode[area]
    for area in customers["Area"]
]
print(customers[["City", "Area", "Pincode"]].head(20))
from datetime import datetime, timedelta
import random

start_date = datetime(2021, 1, 1)
end_date = datetime(2026, 6, 1)

days_between = (end_date - start_date).days

customers["Signup_Date"] = [
    (
        start_date +
        timedelta(days=random.randint(0, days_between))
    ).date()
    for _ in range(len(customers))
]
print(customers["Signup_Date"].head(20))
current_year = 2026

total_orders = []

for signup_date in customers["Signup_Date"]:

    signup_year = signup_date.year
    customer_age = current_year - signup_year

    if customer_age >= 5:
        orders = random.randint(150, 300)

    elif customer_age == 4:
        orders = random.randint(120, 250)

    elif customer_age == 3:
        orders = random.randint(80, 180)

    elif customer_age == 2:
        orders = random.randint(40, 120)

    elif customer_age == 1:
        orders = random.randint(10, 80)

    else:
        orders = random.randint(0, 30)

    total_orders.append(orders)

customers["Total_Orders"] = total_orders

print(
    customers[
        ["Signup_Date", "Total_Orders"]
    ].head(20)
)
ratings = []

for orders in customers["Total_Orders"]:

    if orders == 0:
        rating = None

    elif orders <= 20:
        rating = round(random.uniform(3.0, 4.2), 1)

    elif orders <= 50:
        rating = round(random.uniform(3.5, 4.5), 1)

    elif orders <= 100:
        rating = round(random.uniform(3.8, 4.7), 1)

    elif orders <= 200:
        rating = round(random.uniform(4.0, 4.9), 1)

    else:
        rating = round(random.uniform(4.2, 5.0), 1)

    ratings.append(rating)

customers["Customer_Ratings"] = ratings

print(
    customers[
        ["Total_Orders", "Customer_Ratings"]
    ].head(20)
)
print(customers.info())
print(customers.isnull().sum())
customers["Signup_Date"] = pd.to_datetime(
    customers["Signup_Date"]
)
print(customers.info())
customers.columns = [
    "customer_id",
    "customer_name",
    "city",
    "area",
    "pincode",
    "signup_date",
    "total_orders",
    "customer_ratings"
]
customers.to_csv(
    "OUTPUT/clean_customers.csv",
    index=False
)
print("Clean customers file saved successfully!")
