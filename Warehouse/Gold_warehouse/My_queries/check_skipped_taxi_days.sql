SELECT
    [d].[date]
FROM [dbo].[DimDate] AS [d]
LEFT JOIN [dbo].[FactTaxiDaily] AS [f]
    ON [d].[date] = [f].[date]
WHERE [f].[date] IS NULL
ORDER BY [d].[date];