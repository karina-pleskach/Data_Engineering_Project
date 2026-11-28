SELECT MIN([measurement.period.datetimeTo.utc]) AS min_date,
    MAX([measurement.period.datetimeTo.utc]) AS max_date
FROM [dbo].[OpenAQ_measurements_days]
WHERE [sensors.parameter.id] = 1;

SELECT TOP 1 *
FROM [dbo].[OpenAQ_measurements_days]
WHERE [sensors.parameter.id] = 1 AND 
    [measurement.period.datetimeTo.utc] = (SELECT MAX([measurement.period.datetimeTo.utc])
                                        FROM [dbo].[OpenAQ_measurements_days]
                                        WHERE [sensors.parameter.id] = 1);