SELECT
    parameter_id,
    COUNT(*) AS row_count,
    MIN(date) AS min_date,
    MAX(date) AS max_date
FROM [dbo].[FactAirQualityDaily]
GROUP BY parameter_id
ORDER BY parameter_id;