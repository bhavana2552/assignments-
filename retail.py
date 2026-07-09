import pandas as pd
customers = pd.DataFrame({
    "customer_id": range(1, 16),
    "customer_name": ["Ravi","Anu","Kiran","John","Meena","Jay","Sita","Raj","Jaya","Vikram","Neha","Amit","Jatin","Priya","Arun"],
    "city": ["Dallas","Austin","Houston","Dallas","Chicago","Austin","Dallas","Boston","Houston","Chicago","Dallas","Austin","Boston","Houston","Chicago"],
    "age": [28,34,31,40,25,36,29,45,32,38,27,41,30,35,33]
})

products = pd.DataFrame({
    "product_id": range(101, 121),
    "product_name": ["Laptop","Mobile","TV","Headphones","Chair","Table","Sofa","Bed","Rice","Oil","Sugar","Milk","Shirt","Jeans","Shoes","Watch","AC","Fan","Books","Pen"],
    "category": ["Electronics","Electronics","Electronics","Electronics","Furniture","Furniture","Furniture","Furniture","Grocery","Grocery","Grocery","Grocery","Fashion","Fashion","Fashion","Fashion","Electronics","Electronics","Stationery","Stationery"],
    "price": [800,600,900,120,150,300,700,650,25,40,20,15,35,60,90,200,1000,80,30,5],
    "stock": [15,25,10,50,30,18,8,12,100,80,90,60,45,35,20,15,7,40,70,200]
})

orders = pd.DataFrame({
    "order_id": range(1, 41),
    "customer_id": [1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,1,2,3,4,5,6,7,8,9,10],
    "product_id": [101,102,109,103,113,117,105,107,110,114,102,108,115,104,116,117,101,106,108,109,103,118,102,111,112,101,107,113,115,117,103,104,105,102,106,108,114,116,117,101],
    "quantity": [1,2,10,1,3,1,2,1,5,2,1,1,2,3,1,1,1,2,2,20,1,4,1,10,12,2,1,4,1,1,1,2,1,2,1,1,3,2,1,1],
    "total_amount": [800,1200,250,900,105,1000,300,700,200,120,600,650,180,360,200,1000,800,600,1300,500,900,320,600,200,180,1600,700,140,90,1000,900,240,150,1200,300,650,180,400,1000,800],
    "order_date": pd.to_datetime([
        "2026-01-05","2026-01-06","2026-01-07","2026-01-08","2026-01-09",
        "2026-01-10","2026-01-11","2026-01-12","2026-01-13","2026-01-14",
        "2026-01-15","2026-01-16","2026-01-17","2026-01-18","2026-01-19",
        "2026-01-20","2026-01-21","2026-01-22","2026-01-23","2026-01-24",
        "2026-01-25","2026-01-26","2026-01-27","2026-01-28","2026-01-29",
        "2026-01-30","2026-02-01","2026-02-02","2026-02-03","2026-02-04",
        "2026-02-05","2026-02-06","2026-02-07","2026-02-08","2026-02-09",
        "2026-02-10","2026-02-11","2026-02-12","2026-02-13","2026-02-14"
    ])
})

# 1 to 7
print(customers)
print(products)
print(orders)
print(customers[["customer_name", "city"]])
print(products[["product_name", "price"]])
print(customers["city"].unique())
print(products["category"].unique())

# 8 to 17
print(customers[customers["city"] == "Dallas"])
print(customers[customers["age"] > 30])
print(products[products["price"] > 500])
print(products[products["stock"] < 20])
print(orders[orders["total_amount"] > 1000])
print(customers[(customers["city"] == "Dallas") & (customers["age"] > 30)])
print(customers[customers["city"].isin(["Dallas", "Austin"])])
print(products[products["category"] == "Electronics"])
print(orders[(orders["order_date"] >= "2026-01-10") & (orders["order_date"] <= "2026-02-10")])
print(customers[customers["customer_name"].str.startswith("J")])

# 18 to 22
print(customers.sort_values("age"))
print(products.sort_values("price"))
print(orders.sort_values("total_amount"))
print(products.sort_values("price", ascending=False).head(5))
print(orders.sort_values("total_amount", ascending=False).head(5))

# 23 to 30
print(customers.shape[0])
print(products.shape[0])
print(orders.shape[0])
print(orders["total_amount"].sum())
print(orders["total_amount"].mean())
print(orders["total_amount"].max())
print(orders["total_amount"].min())
print(products["price"].mean())

# 31 to 38
print(customers.groupby("city").size())
print(products.groupby("category").size())
print(orders.groupby("customer_id")["total_amount"].sum())
print(orders.groupby("product_id")["total_amount"].sum())

sales_report = orders.merge(customers, on="customer_id").merge(products, on="product_id")

print(sales_report.groupby("category")["total_amount"].sum())
print(sales_report.groupby("city")["total_amount"].mean())
print(sales_report.groupby("city")["total_amount"].max())
print(sales_report.groupby("product_name")["quantity"].sum())

# 39 to 43
print(sales_report[["customer_name", "total_amount"]])
print(sales_report[["customer_name", "product_name"]])
print(sales_report[["customer_name", "product_name", "quantity", "total_amount"]])
print(sales_report[["customer_name", "city", "product_name", "category", "total_amount"]])
print(sales_report)

# 44 to 52
print(sales_report.groupby("customer_name")["total_amount"].sum().sort_values(ascending=False).head(5))
print(sales_report.groupby("product_name")["quantity"].sum().sort_values(ascending=False).head(5))
print(sales_report.groupby("city")["total_amount"].sum())
print(sales_report.groupby("category")["total_amount"].sum())
print(sales_report.sort_values("total_amount", ascending=False).head(1)[["customer_name", "total_amount"]])
print(sales_report.groupby("customer_name")["order_id"].count()[lambda x: x > 1])

sold_products = orders["product_id"].unique()
print(products[~products["product_id"].isin(sold_products)])

print(sales_report.groupby("category")["total_amount"].sum()[lambda x: x > 10000])
print(sales_report.groupby("city")["total_amount"].sum()[lambda x: x > 20000])

# 53 to 62
products["discount"] = products["price"] * 0.10
orders["tax"] = orders["total_amount"] * 0.05
orders["final_amount"] = orders["total_amount"] + orders["tax"]

customers = customers.rename(columns={"customer_name": "name"})
customers["name_upper"] = customers["name"].str.upper()
customers["name_lower"] = customers["name"].str.lower()

customers["city"] = customers["city"].fillna("Unknown")
customers = customers.drop_duplicates()

print(orders.sample(5))

final_sales_report = orders.merge(customers, on="customer_id").merge(products, on="product_id")
final_sales_report.to_csv("final_sales_report.csv", index=False)