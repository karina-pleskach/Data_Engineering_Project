CREATE TABLE [dbo].[DimDate] (
    [date] DATE NOT NULL,
    [year] SMALLINT NOT NULL,
    [month] SMALLINT NOT NULL,
    [month_name] VARCHAR(9) NOT NULL,
    [day] SMALLINT NOT NULL,
    [day_of_week] SMALLINT NOT NULL,
    [day_name] VARCHAR(9) NOT NULL,
    [season] VARCHAR(6) NOT NULL
);

ALTER TABLE [dbo].[DimDate]
ADD CONSTRAINT [PK_DimDate] PRIMARY KEY NONCLUSTERED ([date]) NOT ENFORCED;

CREATE TABLE [dbo].[DimZone] (
    [LocationID] INT NOT NULL,
    [Borough] VARCHAR(50),
    [Zone] VARCHAR(50),
    [service_zone] VARCHAR(50)
);

ALTER TABLE [dbo].[DimZone]
ADD CONSTRAINT [PK_DimZone] PRIMARY KEY NONCLUSTERED ([LocationID]) NOT ENFORCED;

CREATE TABLE [dbo].[DimTaxiType] (
    [taxi_type_id] SMALLINT NOT NULL,
    [taxi_type] VARCHAR(10) NOT NULL
);

ALTER TABLE [dbo].[DimTaxiType]
ADD CONSTRAINT [PK_DimTaxiType] PRIMARY KEY NONCLUSTERED ([taxi_type_id]) NOT ENFORCED;

CREATE TABLE [dbo].[DimTime] (
    [hour] SMALLINT NOT NULL,
    [time_label] VARCHAR(5) NOT NULL,
    [time_of_day] VARCHAR(20) NOT NULL
);

ALTER TABLE [dbo].[DimTime]
ADD CONSTRAINT [PK_DimTime] PRIMARY KEY NONCLUSTERED ([hour]) NOT ENFORCED;

INSERT INTO [dbo].[DimTime] ([hour], [time_label], [time_of_day])
VALUES (0, '00:00', 'Night'),
    (1, '01:00', 'Night'),
    (2, '02:00', 'Night'),
    (3, '03:00', 'Night'),
    (4, '04:00', 'Night'),
    (5, '05:00', 'Early morning'),
    (6, '06:00', 'Early morning'),
    (7, '07:00', 'Early morning'),
    (8, '08:00', 'Morning'),
    (9, '09:00', 'Morning'),
    (10, '10:00', 'Morning'),
    (11, '11:00', 'Morning'),
    (12, '12:00', 'Afternoon'),
    (13, '13:00', 'Afternoon'),
    (14, '14:00', 'Afternoon'),
    (15, '15:00', 'Afternoon'),
    (16, '16:00', 'Afternoon'),
    (17, '17:00', 'Evening'),
    (18, '18:00', 'Evening'),
    (19, '19:00', 'Evening'),
    (20, '20:00', 'Late evening'),
    (21, '21:00', 'Late evening'),
    (22, '22:00', 'Late evening'),
    (23, '23:00', 'Late evening');

CREATE TABLE [dbo].[FactTaxiDaily] (
    [date] DATE NOT NULL,
    [pickup_location_id] INT NOT NULL,
    [dropoff_location_id] INT NOT NULL,
    [taxi_type_id] SMALLINT NOT NULL,
    [trip_count] BIGINT NOT NULL,
    [total_distance] FLOAT,
    [avg_trip_distance] FLOAT,
    [total_fare] FLOAT,
    [avg_fare] FLOAT,
    [total_amount] FLOAT,
    [avg_total_amount] FLOAT,
    [total_tip] FLOAT,
    [avg_tip] FLOAT
);

ALTER TABLE [dbo].[FactTaxiDaily]
ADD CONSTRAINT [PK_FactTaxiDaily] PRIMARY KEY NONCLUSTERED ([date], [pickup_location_id], [dropoff_location_id], [taxi_type_id]) NOT ENFORCED;

CREATE TABLE [dbo].[FactTaxiHourly] (
    [date] DATE NOT NULL,
    [hour] SMALLINT NOT NULL,
    [pickup_location_id] INT NOT NULL,
    [dropoff_location_id] INT NOT NULL,
    [taxi_type_id] SMALLINT NOT NULL,
    [trip_count] BIGINT NOT NULL,
    [total_distance] FLOAT,
    [avg_trip_distance] FLOAT,
    [total_fare] FLOAT,
    [avg_fare] FLOAT,
    [total_amount] FLOAT,
    [avg_total_amount] FLOAT,
    [total_tip] FLOAT,
    [avg_tip] FLOAT
);

ALTER TABLE [dbo].[FactTaxiHourly]
ADD CONSTRAINT [PK_FactTaxiHourly] PRIMARY KEY NONCLUSTERED ([date], [hour], [pickup_location_id], [dropoff_location_id], [taxi_type_id]) NOT ENFORCED;

CREATE TABLE [dbo].[DimAirQualityParameter] (
    [parameter_id] INT NOT NULL,
    [parameter_name] VARCHAR(50) NOT NULL,
    [parameter_display_name] VARCHAR(50),
    [parameter_units] VARCHAR(50)
);

ALTER TABLE [dbo].[DimAirQualityParameter]
ADD CONSTRAINT [PK_DimAirQualityParameter] PRIMARY KEY NONCLUSTERED ([parameter_id]) NOT ENFORCED;

CREATE TABLE [dbo].[FactAirQualityDaily] (
    [date] DATE NOT NULL,
    [location_id] BIGINT NOT NULL,
    [parameter_id] INT NOT NULL,
    [avg_measurement] FLOAT NOT NULL,
    [median_measurement] FLOAT NOT NULL,
    [min_measurement] FLOAT NOT NULL,
    [max_measurement] FLOAT NOT NULL,
    [stddev_measurement] FLOAT,
    [measurement_count] BIGINT NOT NULL
);

ALTER TABLE [dbo].[FactAirQualityDaily]
ADD CONSTRAINT [PK_FactAirQualityDaily] PRIMARY KEY NONCLUSTERED ([date], [location_id], [parameter_id]) NOT ENFORCED;

CREATE TABLE [dbo].[FactAirQualityHourly] (
    [date] DATE NOT NULL,
    [hour] SMALLINT NOT NULL,
    [location_id] BIGINT NOT NULL,
    [parameter_id] INT NOT NULL,
    [avg_measurement] FLOAT NOT NULL,
    [median_measurement] FLOAT NOT NULL,
    [min_measurement] FLOAT NOT NULL,
    [max_measurement] FLOAT NOT NULL,
    [stddev_measurement] FLOAT,
    [measurement_count] BIGINT NOT NULL
);

ALTER TABLE [dbo].[FactAirQualityHourly]
ADD CONSTRAINT [PK_FactAirQualityHourly] PRIMARY KEY NONCLUSTERED ([date], [hour], [location_id], [parameter_id]) NOT ENFORCED;

CREATE TABLE [dbo].[DimFX] (
    [date] DATE NOT NULL,
    [usd_to_eur_multiplier] FLOAT NOT NULL
);

ALTER TABLE [dbo].[DimFX]
ADD CONSTRAINT [PK_DimFX] PRIMARY KEY NONCLUSTERED ([date]) NOT ENFORCED;

CREATE TABLE [dbo].[DimGDP] (
    [year] SMALLINT NOT NULL,
    [gdp_value] FLOAT NOT NULL
);

ALTER TABLE [dbo].[DimGDP]
ADD CONSTRAINT [PK_DimGDP] PRIMARY KEY NONCLUSTERED ([year]) NOT ENFORCED;

ALTER TABLE [dbo].[DimDate]
ADD [season_number] SMALLINT;

CREATE TABLE [dbo].[DimTimeOfDay] (
    [time_of_day] VARCHAR(20) NOT NULL,
    [sort_order] SMALLINT NOT NULL
);

ALTER TABLE [dbo].[DimTimeOfDay]
ADD CONSTRAINT [PK_DimTimeOfDay] PRIMARY KEY NONCLUSTERED ([time_of_day]) NOT ENFORCED;

INSERT INTO [dbo].[DimTimeOfDay] ([time_of_day], [sort_order])
VALUES ('Night', 1),
    ('Early morning', 2),
    ('Morning', 3),
    ('Afternoon', 4),
    ('Evening', 5),
    ('Late evening', 6);
