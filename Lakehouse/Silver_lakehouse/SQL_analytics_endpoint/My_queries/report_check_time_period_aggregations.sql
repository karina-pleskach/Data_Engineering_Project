WITH trips AS (
    SELECT pickup_datetime, fare_amount, total_amount
    FROM dbo.yellow_tripdata
    UNION ALL
    SELECT pickup_datetime, fare_amount, total_amount
    FROM dbo.green_tripdata
    UNION ALL
    SELECT pickup_datetime, NULL, NULL
    FROM dbo.fhv_tripdata
    UNION ALL
    SELECT pickup_datetime, fare_amount, total_amount
    FROM dbo.fhvhv_tripdata
) SELECT '2025' AS period,
    COUNT_BIG(*) AS total_trips,
    AVG(fare_amount) AS avg_fare,
    AVG(total_amount) AS avg_revenue
FROM trips
WHERE pickup_datetime >= '2025-01-01' AND pickup_datetime < '2026-01-01'
UNION ALL
SELECT 'September',
    COUNT_BIG(*),
    AVG(fare_amount),
    AVG(total_amount)
FROM trips
WHERE MONTH(pickup_datetime) = 9
UNION ALL
SELECT 'Early morning',
    COUNT_BIG(*),
    AVG(fare_amount),
    AVG(total_amount)
FROM trips
WHERE DATEPART(HOUR, pickup_datetime) BETWEEN 5 AND 7
UNION ALL
SELECT '16:00',
    COUNT_BIG(*),
    AVG(fare_amount),
    AVG(total_amount)
FROM trips
WHERE DATEPART(HOUR, pickup_datetime) = 16;