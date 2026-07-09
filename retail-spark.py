from pyspark.sql import SparkSession

from pyspark.sql.functions import col, sum, avg, max, min, count, upper, lower, rand

spark = SparkSession.builder.appName("RetailAnalytics").getOrCreate()

customers_df = spark.createDataFrame([
    (1,'Ravi','Dallas',28),(2,'Anu','Austin',34),(3,'Kiran','Houston',31),
    (4,'John','Dallas',40),(5,'Meena','Chicago',25),(6,'Jay','Austin',36),
    (7,'Sita','Dallas',29),(8,'Raj','Boston',45),(9,'Jaya','Houston',32),
    (10,'Vikram','Chicago',38),(11,'Neha','Dallas',27),(12,'Amit','Austin',41),
    (13,'Jatin','Boston',30),(14,'Priya','Houston',35),(15,'Arun','Chicago',33)
], ["customer_id","customer_name","city","age"])

products_df = spark.createDataFrame([
    (101,'Laptop','Electronics',800,15),(102,'Mobile','Electronics',600,25),
    (103,'TV','Electronics',900,10),(104,'Headphones','Electronics',120,50),
    (105,'Chair','Furniture',150,30),(106,'Table','Furniture',300,18),
    (107,'Sofa','Furniture',700,8),(108,'Bed','Furniture',650,12),
    (109,'Rice','Grocery',25,100),(110,'Oil','Grocery',40,80),
    (111,'Sugar','Grocery',20,90),(112,'Milk','Grocery',15,60),
    (113,'Shirt','Fashion',35,45),(114,'Jeans','Fashion',60,35),
    (115,'Shoes','Fashion',90,20),(116,'Watch','Fashion',200,15),
    (117,'AC','Electronics',1000,7),(118,'Fan','Electronics',80,40),
    (119,'Books','Stationery',30,70),(120,'Pen','Stationery',5,200)
], ["product_id","product_name","category","price","stock"])

orders_df = spark.createDataFrame([
    (1,1,101,1,800,'2026-01-05'),(2,2,102,2,1200,'2026-01-06'),
    (3,3,109,10,250,'2026-01-07'),(4,4,103,1,900,'2026-01-08'),
    (5,5,113,3,105,'2026-01-09'),(6,6,117,1,1000,'2026-01-10'),
    (7,7,105,2,300,'2026-01-11'),(8,8,107,1,700,'2026-01-12'),
    (9,9,110,5,200,'2026-01-13'),(10,10,114,2,120,'2026-01-14'),
    (11,11,102,1,600,'2026-01-15'),(12,12,108,1,650,'2026-01-16'),
    (13,13,115,2,180,'2026-01-17'),(14,14,104,3,360,'2026-01-18'),
    (15,15,116,1,200,'2026-01-19'),(16,1,117,1,1000,'2026-01-20'),
    (17,2,101,1,800,'2026-01-21'),(18,3,106,2,600,'2026-01-22'),
    (19,4,108,2,1300,'2026-01-23'),(20,5,109,20,500,'2026-01-24'),
    (21,6,103,1,900,'2026-01-25'),(22,7,118,4,320,'2026-01-26'),
    (23,8,102,1,600,'2026-01-27'),(24,9,111,10,200,'2026-01-28'),
    (25,10,112,12,180,'2026-01-29'),(26,11,101,2,1600,'2026-01-30'),
    (27,12,107,1,700,'2026-02-01'),(28,13,113,4,140,'2026-02-02'),
    (29,14,115,1,90,'2026-02-03'),(30,15,117,1,1000,'2026-02-04'),
    (31,1,103,1,900,'2026-02-05'),(32,2,104,2,240,'2026-02-06'),
    (33,3,105,1,150,'2026-02-07'),(34,4,102,2,1200,'2026-02-08'),
    (35,5,106,1,300,'2026-02-09'),(36,6,108,1,650,'2026-02-10'),
    (37,7,114,3,180,'2026-02-11'),(38,8,116,2,400,'2026-02-12'),
    (39,9,117,1,1000,'2026-02-13'),(40,10,101,1,800,'2026-02-14')
], ["order_id","customer_id","product_id","quantity","total_amount","order_date"])

# 1 to 7
customers_df.show()
products_df.show()
orders_df.show()
customers_df.select("customer_name","city").show()
products_df.select("product_name","price").show()
customers_df.select("city").distinct().show()
products_df.select("category").distinct().show()

# 8 to 17
customers_df.filter(col("city") == "Dallas").show()
customers_df.filter(col("age") > 30).show()
products_df.filter(col("price") > 500).show()
products_df.filter(col("stock") < 20).show()
orders_df.filter(col("total_amount") > 1000).show()
customers_df.filter((col("city") == "Dallas") & (col("age") > 30)).show()
customers_df.filter(col("city").isin("Dallas","Austin")).show()
products_df.filter(col("category") == "Electronics").show()
orders_df.filter(col("order_date").between("2026-01-10","2026-02-10")).show()
customers_df.filter(col("customer_name").startswith("J")).show()

# 18 to 22
customers_df.orderBy("age").show()
products_df.orderBy("price").show()
orders_df.orderBy("total_amount").show()
products_df.orderBy(col("price").desc()).show(5)
orders_df.orderBy(col("total_amount").desc()).show(5)

# 23 to 30
customers_df.count()
products_df.count()
orders_df.count()
orders_df.agg(sum("total_amount")).show()
orders_df.agg(avg("total_amount")).show()
orders_df.agg(max("total_amount")).show()
orders_df.agg(min("total_amount")).show()
products_df.agg(avg("price")).show()

# 31 to 38
customers_df.groupBy("city").count().show()
products_df.groupBy("category").count().show()
orders_df.groupBy("customer_id").agg(sum("total_amount").alias("total_sales")).show()
orders_df.groupBy("product_id").agg(sum("total_amount").alias("total_sales")).show()

sales_df = orders_df.join(customers_df, "customer_id").join(products_df, "product_id")

sales_df.groupBy("category").agg(sum("total_amount").alias("total_sales")).show()
sales_df.groupBy("city").agg(avg("total_amount").alias("avg_order_value")).show()
sales_df.groupBy("city").agg(max("total_amount").alias("max_order_amount")).show()
sales_df.groupBy("product_name").agg(sum("quantity").alias("total_quantity")).show()

# 39 to 43
sales_df.select("customer_name","total_amount").show()
sales_df.select("customer_name","product_name").show()
sales_df.select("customer_name","product_name","quantity","total_amount").show()
sales_df.select("customer_name","city","product_name","category","total_amount").show()
sales_df.show()

# 44 to 52
sales_df.groupBy("customer_name").agg(sum("total_amount").alias("total_spending")).orderBy(col("total_spending").desc()).show(5)
sales_df.groupBy("product_name").agg(sum("quantity").alias("total_sold")).orderBy(col("total_sold").desc()).show(5)
sales_df.groupBy("city").agg(sum("total_amount").alias("revenue")).show()
sales_df.groupBy("category").agg(sum("total_amount").alias("revenue")).show()
sales_df.orderBy(col("total_amount").desc()).select("customer_name","total_amount").show(1)
sales_df.groupBy("customer_name").agg(count("order_id").alias("order_count")).filter(col("order_count") > 1).show()

products_df.join(orders_df, "product_id", "left_anti").show()

sales_df.groupBy("category").agg(sum("total_amount").alias("sales")).filter(col("sales") > 10000).show()
sales_df.groupBy("city").agg(sum("total_amount").alias("sales")).filter(col("sales") > 20000).show()

# 53 to 62
products_df = products_df.withColumn("discount", col("price") * 0.10)
orders_df = orders_df.withColumn("tax", col("total_amount") * 0.05)
orders_df = orders_df.withColumn("final_amount", col("total_amount") + col("tax"))

customers_df = customers_df.withColumnRenamed("customer_name", "name")
customers_df = customers_df.withColumn("name_upper", upper(col("name")))
customers_df = customers_df.withColumn("name_lower", lower(col("name")))

customers_df = customers_df.fillna({"city": "Unknown"})
customers_df = customers_df.dropDuplicates()

orders_df.orderBy(rand()).show(5)

final_sales_report = orders_df.join(customers_df, "customer_id").join(products_df, "product_id")

final_sales_report.write.mode("overwrite").option("header", True).csv("final_sales_report")