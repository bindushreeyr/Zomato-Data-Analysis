-- Zomato Food Delivery Performance Analysis
-- Database: SQLite

-- 1. Total orders
SELECT COUNT(*) AS total_orders
FROM deliveries;


-- 2. Overall delivery KPIs
SELECT
    COUNT(*) AS total_orders,
    ROUND(AVG(delivery_time_min), 2) AS avg_delivery_time,
    MIN(delivery_time_min) AS fastest_delivery,
    MAX(delivery_time_min) AS slowest_delivery,
    ROUND(AVG(delivery_person_ratings), 2) AS avg_rating
FROM deliveries;


-- 3. Delivery performance distribution
SELECT
    delivery_performance,
    COUNT(*) AS total_orders,
    ROUND(COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM deliveries), 2) AS percentage
FROM deliveries
GROUP BY delivery_performance
ORDER BY total_orders DESC;


-- 4. Traffic analysis
SELECT
    road_traffic_density,
    COUNT(*) AS total_orders,
    ROUND(AVG(delivery_time_min), 2) AS avg_delivery_time
FROM deliveries
GROUP BY road_traffic_density
ORDER BY avg_delivery_time DESC;


-- 5. Weather analysis
SELECT
    weather_conditions,
    COUNT(*) AS total_orders,
    ROUND(AVG(delivery_time_min), 2) AS avg_delivery_time
FROM deliveries
GROUP BY weather_conditions
ORDER BY avg_delivery_time DESC;


-- 6. Distance analysis
SELECT
    distance_category,
    COUNT(*) AS total_orders,
    ROUND(AVG(delivery_time_min), 2) AS avg_delivery_time
FROM deliveries
GROUP BY distance_category
ORDER BY avg_delivery_time DESC;


-- 7. Top 5 busiest ordering hours
SELECT
    CAST(order_hour AS INTEGER) AS order_hour,
    COUNT(*) AS total_orders
FROM deliveries
WHERE order_hour IS NOT NULL
GROUP BY order_hour
ORDER BY total_orders DESC
LIMIT 5;


-- 8. Vehicle performance
SELECT
    type_of_vehicle,
    COUNT(*) AS total_orders,
    ROUND(AVG(delivery_time_min), 2) AS avg_delivery_time
FROM deliveries
GROUP BY type_of_vehicle
ORDER BY avg_delivery_time;


-- 9. Festival analysis
SELECT
    festival,
    COUNT(*) AS total_orders,
    ROUND(AVG(delivery_time_min), 2) AS avg_delivery_time
FROM deliveries
WHERE festival IN ('Yes', 'No')
GROUP BY festival;


-- 10. Orders taking more than 40 minutes
SELECT
    COUNT(*) AS high_delivery_orders,
    ROUND(COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM deliveries), 2) AS percentage
FROM deliveries
WHERE delivery_time_min > 40;