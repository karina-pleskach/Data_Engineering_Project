SELECT *
FROM dbo.FactTaxiDaily
WHERE taxi_type_id IS NULL;

SELECT *
FROM dbo.FactTaxiHourly
WHERE taxi_type_id IS NULL;
