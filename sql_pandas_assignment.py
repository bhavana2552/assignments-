import pandas as pd
import numpy as np

drivers = pd.DataFrame({
    "driver_id": [1,2,3,4,5,6,7,8,9,10],
    "driver_name": [
        "John Smith", "Alice Brown", "James Wilson", "Maria Garcia",
        "David Lee", "Jennifer Davis", "Robert Miller", "Amanda Clark",
        "Jason Moore", "Sophia Taylor"
    ],
    "city": [
        "Charlotte", "Atlanta", "Dallas", "Charlotte", "Houston",
        "Atlanta", "Dallas", np.nan, "Charlotte", "Chicago"
    ],
    "rating": [4.70, 4.40, 4.90, 4.60, 4.20, 4.80, 4.10, 4.30, 4.95, 4.55]
})

vehicles = pd.DataFrame({
    "vehicle_id": [101,102,103,104,105,106,107,108,109,110],
    "driver_id": [1,2,3,4,5,6,7,8,9,10],
    "vehicle_type": ["Sedan","SUV","Sedan","Van","SUV","Sedan","Truck","Sedan","SUV","Van"],
    "vehicle_year": [2020,2021,2019,2022,2018,2023,2020,2017,2021,2022]
})

trips = pd.DataFrame({
    "trip_id": list(range(1001, 1026)),
    "driver_id": [1,1,2,2,3,3,4,4,5,5,6,6,7,7,8,8,9,9,10,10,1,3,4,6,9],
    "fare": [45.50,75.00,22.30,18.00,95.75,40.00,60.25,35.50,15.00,28.75,
             85.00,48.50,32.00,12.50,55.00,25.00,110.00,70.00,42.25,20.00,
             90.00,65.00,30.00,100.00,58.00],
    "trip_type": ["Standard","Premium","Standard","Shared","Premium","Standard","Premium",
                  "Standard","Shared","Standard","Premium","Standard","Standard","Shared",
                  "Premium","Standard","Premium","Premium","Standard","Shared","Premium",
                  "Standard","Shared","Premium","Standard"],
    "trip_date": pd.to_datetime([
        "2026-07-01","2026-07-02","2026-07-02","2026-07-03","2026-07-03",
        "2026-07-04","2026-07-04","2026-07-05","2026-07-05","2026-07-06",
        "2026-07-06","2026-07-07","2026-07-07","2026-07-08","2026-07-08",
        "2026-07-09","2026-07-09","2026-07-10","2026-07-10","2026-07-11",
        "2026-07-11","2026-07-12","2026-07-12","2026-07-13","2026-07-13"
    ])
})
# 1
drivers

# 2
drivers[["driver_name", "city"]]

# 3
trips

# 4
vehicles

# 5
drivers["city"].unique()

# 6
drivers[drivers["city"] == "Charlotte"]

# 7
drivers[drivers["rating"] > 4.5]

# 8
trips[trips["fare"] > 50]

# 9
drivers[drivers["city"].isin(["Charlotte", "Atlanta"])]

# 10
drivers[(drivers["city"] == "Charlotte") & (drivers["rating"] > 4.5)]

# 11
drivers[drivers["city"].isin(["Charlotte", "Atlanta", "Dallas"])]

# 12
trips[trips["fare"].between(20, 80)]

# 13
drivers[drivers["driver_name"].str.startswith("J")]

# 14
drivers[drivers["city"].isnull()]

# 15
drivers.sort_values("rating", ascending=False)

# 16
trips.sort_values("fare", ascending=False)

# 17
trips.sort_values("fare", ascending=False).head(5)

# 18
drivers["driver_id"].count()

# 19
trips["trip_id"].count()

# 20
trips["fare"].sum()

# 21
trips["fare"].mean()

# 22
trips["fare"].max()

# 23
trips["fare"].min()

# 24
drivers.groupby("city")["driver_id"].count()

# 25
trips.groupby("trip_type")["trip_id"].count()

# 26
trips.groupby("driver_id")["fare"].sum()

# 27
trips.groupby("trip_type")["fare"].mean()

# 28
trips.groupby("trip_type")["fare"].max()

# 29
trips.groupby("trip_type")["fare"].min()

# 30
revenue_by_driver = trips.groupby("driver_id")["fare"].sum().reset_index()
revenue_by_driver[revenue_by_driver["fare"] > 200]

# 31
avg_fare = trips.groupby("trip_type")["fare"].mean().reset_index()
avg_fare[avg_fare["fare"] > 40]

# 32
drivers.merge(trips, on="driver_id")[["driver_name", "fare"]]

# 33
drivers.merge(trips, on="driver_id")[["driver_name", "trip_type"]]

# 34
drivers.merge(vehicles, on="driver_id")[["driver_name", "vehicle_type"]]

# 35
drivers.merge(vehicles, on="driver_id")[["driver_name", "vehicle_year"]]

# 36
drivers.merge(vehicles, on="driver_id").merge(trips, on="driver_id")[["driver_name", "vehicle_type", "fare"]]

# 37
drivers["rating_bonus"] = drivers["rating"] * 100

# 38
trips["platform_fee"] = trips["fare"] * 0.10

# 39
drivers["driver_name"].str.upper()

# 40
drivers["driver_name"].str.lower()

# 41
drivers[drivers["driver_name"].str.contains("a", case=False)]

# 42
drivers.isnull().sum()

# 43
drivers["city"] = drivers["city"].fillna("Unknown")

# 44
drivers.dropna()

# 45
drivers.rename(columns={"driver_name": "name"})

# 46
drivers.sample(5)

# 47
drivers.to_csv("drivers.csv", index=False)

# 48
drivers_new = pd.read_csv("drivers.csv")
drivers_new