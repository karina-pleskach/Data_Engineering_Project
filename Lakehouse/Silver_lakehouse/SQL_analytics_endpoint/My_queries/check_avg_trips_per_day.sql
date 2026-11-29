SELECT COUNT_BIG(*) AS total_trips,
    CAST(COUNT_BIG(*) AS FLOAT) /
        COUNT_BIG(DISTINCT CAST(pickup_datetime AS DATE)) AS avg_trips_per_day
FROM (SELECT pickup_datetime FROM dbo.yellow_tripdata
    UNION ALL
    SELECT pickup_datetime FROM dbo.green_tripdata
    UNION ALL
    SELECT pickup_datetime FROM dbo.fhv_tripdata
    UNION ALL
    SELECT pickup_datetime FROM dbo.fhvhv_tripdata
) AS trips;