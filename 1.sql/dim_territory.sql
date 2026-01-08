
DROP TABLE IF EXISTS dim_territory;
GO

CREATE TABLE dim_territory (
    territory_key INT IDENTITY(1,1) PRIMARY KEY,
    territory_id INT NOT NULL,
    region_group VARCHAR(50),
    country VARCHAR(50)
);
GO

INSERT INTO dim_territory (territory_id, region_group, country)
SELECT
    TerritoryID,
    [Group],
    CountryRegionCode
FROM AdventureWorks2022.Sales.SalesTerritory;
GO
