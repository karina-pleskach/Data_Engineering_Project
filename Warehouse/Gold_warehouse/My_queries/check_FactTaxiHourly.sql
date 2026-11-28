SELECT
    taxi_type_id,
    MIN(date) AS min_date,
    MAX(date) AS max_date
FROM [dbo].[FactTaxiHourly]
GROUP BY taxi_type_id
ORDER BY taxi_type_id;

SELECT [date],
    [hour],
    [pickup_location_id],
    [dropoff_location_id],
    [taxi_type_id],
    COUNT(*) AS duplicate_count
FROM [dbo].[FactTaxiHourly]
GROUP BY [date], [hour], [pickup_location_id], [dropoff_location_id], [taxi_type_id]
HAVING COUNT(*) > 1;

SELECT DISTINCT MONTH([date]) AS month, YEAR([date]) AS year
FROM [dbo].[FactTaxiHourly]
ORDER BY [year], [month];

SELECT TOP 5 [date], [hour], [pickup_location_id], [dropoff_location_id], [trip_count]
FROM [dbo].[FactTaxiHourly]
WHERE [trip_count] = (SELECT MAX([trip_count])
                    FROM [dbo].[FactTaxiHourly]);
