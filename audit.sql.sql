CREATE TABLE drivers (
    driver_id INT PRIMARY KEY,
    driver_name VARCHAR(50),
    city VARCHAR(50),
    rating DECIMAL(3,2)
);



CREATE TABLE trips (
    trip_id INT PRIMARY KEY,
    driver_id INT,
    fare DECIMAL(10,2),
    trip_type VARCHAR(20),
    trip_date DATE
);


CREATE TABLE vehicles (
    vehicle_id INT PRIMARY KEY,
    driver_id INT,
    vehicle_type VARCHAR(20),
    vehicle_year INT
);

-- Audit Tables

CREATE TABLE drivers_audit (
    audit_id INT PRIMARY KEY,
    driver_id INT,
    action_type VARCHAR(20),
    action_date TIMESTAMP
);

CREATE TABLE trips_audit (
    audit_id INT PRIMARY KEY,
    trip_id INT,
    action_type VARCHAR(20),
    action_date TIMESTAMP
);

CREATE TABLE vehicles_audit (
    audit_id INT PRIMARY KEY,
    vehicle_id INT,
    action_type VARCHAR(20),
    action_date TIMESTAMP
);
-- Insert Data

INSERT INTO drivers VALUES
(1, 'John Smith', 'Charlotte', 4.70),
(2, 'Alice Brown', 'Atlanta', 4.40),
(3, 'James Wilson', 'Dallas', 4.90),
(4, 'Maria Garcia', 'Charlotte', 4.60),
(5, 'David Lee', 'Houston', 4.20),
(6, 'Jennifer Davis', 'Atlanta', 4.80),
(7, 'Robert Miller', 'Dallas', 4.10),
(8, 'Amanda Clark', NULL, 4.30),
(9, 'Jason Moore', 'Charlotte', 4.95),
(10, 'Sophia Taylor', 'Chicago', 4.55);

INSERT INTO vehicles VALUES
(101, 1, 'Sedan', 2020),
(102, 2, 'SUV', 2021),
(103, 3, 'Sedan', 2019),
(104, 4, 'Van', 2022),
(105, 5, 'SUV', 2018),
(106, 6, 'Sedan', 2023),
(107, 7, 'Truck', 2020),
(108, 8, 'Sedan', 2017),
(109, 9, 'SUV', 2021),
(110, 10, 'Van', 2022);

INSERT INTO trips VALUES
(1001, 1, 45.50, 'Standard', '2026-07-01'),
(1002, 1, 75.00, 'Premium', '2026-07-02'),
(1003, 2, 22.30, 'Standard', '2026-07-02'),
(1004, 2, 18.00, 'Shared', '2026-07-03'),
(1005, 3, 95.75, 'Premium', '2026-07-03'),
(1006, 3, 40.00, 'Standard', '2026-07-04'),
(1007, 4, 60.25, 'Premium', '2026-07-04'),
(1008, 4, 35.50, 'Standard', '2026-07-05'),
(1009, 5, 15.00, 'Shared', '2026-07-05'),
(1010, 5, 28.75, 'Standard', '2026-07-06'),
(1011, 6, 85.00, 'Premium', '2026-07-06'),
(1012, 6, 48.50, 'Standard', '2026-07-07'),
(1013, 7, 32.00, 'Standard', '2026-07-07'),
(1014, 7, 12.50, 'Shared', '2026-07-08'),
(1015, 8, 55.00, 'Premium', '2026-07-08'),
(1016, 8, 25.00, 'Standard', '2026-07-09'),
(1017, 9, 110.00, 'Premium', '2026-07-09'),
(1018, 9, 70.00, 'Premium', '2026-07-10'),
(1019, 10, 42.25, 'Standard', '2026-07-10'),
(1020, 10, 20.00, 'Shared', '2026-07-11'),
(1021, 1, 90.00, 'Premium', '2026-07-11'),
(1022, 3, 65.00, 'Standard', '2026-07-12'),
(1023, 4, 30.00, 'Shared', '2026-07-12'),
(1024, 6, 100.00, 'Premium', '2026-07-13'),
(1025, 9, 58.00, 'Standard', '2026-07-13');

-- 1
SELECT * FROM drivers;

-- 2
SELECT driver_name, city FROM drivers;

-- 3
SELECT * FROM trips;

-- 4
SELECT * FROM vehicles;

-- 5
SELECT DISTINCT city FROM drivers;

-- 6
SELECT * FROM drivers WHERE city = 'Charlotte';

-- 7
SELECT * FROM drivers WHERE rating > 4.5;

-- 8
SELECT * FROM trips WHERE fare > 50;

-- 9
SELECT * FROM drivers WHERE city IN ('Charlotte', 'Atlanta');

-- 10
SELECT * FROM drivers 
WHERE city = 'Charlotte' AND rating > 4.5;

-- 11
SELECT * FROM drivers 
WHERE city IN ('Charlotte', 'Atlanta', 'Dallas');

-- 12
SELECT * FROM trips 
WHERE fare BETWEEN 20 AND 80;

-- 13
SELECT * FROM drivers 
WHERE driver_name LIKE 'J%';

-- 14
SELECT * FROM drivers 
WHERE city IS NULL;

-- 15
SELECT * FROM drivers 
ORDER BY rating DESC;

-- 16
SELECT * FROM trips 
ORDER BY fare DESC;

-- 17
SELECT * FROM trips 
ORDER BY fare DESC 
LIMIT 5;

-- 18
SELECT COUNT(*) AS driver_count FROM drivers;

-- 19
SELECT COUNT(*) AS trip_count FROM trips;

-- 20
SELECT SUM(fare) AS total_revenue FROM trips;

-- 21
SELECT AVG(fare) AS average_fare FROM trips;

-- 22
SELECT MAX(fare) AS highest_fare FROM trips;

-- 23
SELECT MIN(fare) AS lowest_fare FROM trips;

-- 24
SELECT city, COUNT(*) AS driver_count
FROM drivers
GROUP BY city;

-- 25
SELECT trip_type, COUNT(*) AS trip_count
FROM trips
GROUP BY trip_type;

-- 26
SELECT driver_id, SUM(fare) AS total_revenue
FROM trips
GROUP BY driver_id;

-- 27
SELECT trip_type, AVG(fare) AS average_fare
FROM trips
GROUP BY trip_type;

-- 28
SELECT trip_type, MAX(fare) AS max_fare
FROM trips
GROUP BY trip_type;

-- 29
SELECT trip_type, MIN(fare) AS min_fare
FROM trips
GROUP BY trip_type;

-- 30
SELECT driver_id, SUM(fare) AS total_revenue
FROM trips
GROUP BY driver_id
HAVING SUM(fare) > 200;

-- 31
SELECT trip_type, AVG(fare) AS average_fare
FROM trips
GROUP BY trip_type
HAVING AVG(fare) > 40;

-- 32
SELECT d.driver_name, t.fare
FROM drivers d
JOIN trips t ON d.driver_id = t.driver_id;

-- 33
SELECT d.driver_name, t.trip_type
FROM drivers d
JOIN trips t ON d.driver_id = t.driver_id;

-- 34
SELECT d.driver_name, v.vehicle_type
FROM drivers d
JOIN vehicles v ON d.driver_id = v.driver_id;

-- 35
SELECT d.driver_name, v.vehicle_year
FROM drivers d
JOIN vehicles v ON d.driver_id = v.driver_id;

-- 36
SELECT d.driver_name, v.vehicle_type, t.fare
FROM drivers d
JOIN vehicles v ON d.driver_id = v.driver_id
JOIN trips t ON d.driver_id = t.driver_id;

-- 37
SELECT *, rating * 100 AS rating_bonus
FROM drivers;

-- 38
SELECT *, fare * 0.10 AS platform_fee
FROM trips;

-- 39
SELECT UPPER(driver_name) AS upper_name
FROM drivers;

-- 40
SELECT LOWER(driver_name) AS lower_name
FROM drivers;

-- 41
SELECT * FROM drivers
WHERE LOWER(driver_name) LIKE '%a%';

-- 42
SELECT
SUM(CASE WHEN driver_id IS NULL THEN 1 ELSE 0 END) AS driver_id_nulls,
SUM(CASE WHEN driver_name IS NULL THEN 1 ELSE 0 END) AS driver_name_nulls,
SUM(CASE WHEN city IS NULL THEN 1 ELSE 0 END) AS city_nulls,
SUM(CASE WHEN rating IS NULL THEN 1 ELSE 0 END) AS rating_nulls
FROM drivers;

-- 43
SELECT driver_id, driver_name, COALESCE(city, 'Unknown') AS city, rating
FROM drivers;

-- 44
SELECT * FROM drivers
WHERE driver_id IS NOT NULL
AND driver_name IS NOT NULL
AND city IS NOT NULL
AND rating IS NOT NULL;

-- 45
SELECT driver_name AS name, city, rating
FROM drivers;

-- 46
SELECT * FROM drivers
ORDER BY RANDOM()
LIMIT 5;
