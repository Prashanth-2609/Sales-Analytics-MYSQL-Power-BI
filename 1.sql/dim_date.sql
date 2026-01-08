DROP TABLE IF EXISTS dim_date;
GO

CREATE TABLE dim_date (
    date_key DATE PRIMARY KEY,
    day INT,
    day_name VARCHAR(20),
    month INT,
    month_name VARCHAR(20),
    quarter INT,
    year INT
);
GO

INSERT INTO dim_date
SELECT DISTINCT
    CAST(OrderDate AS DATE) AS date_key,
    DAY(OrderDate),
    DATENAME(WEEKDAY, OrderDate),
    MONTH(OrderDate),
    DATENAME(MONTH, OrderDate),
    DATEPART(QUARTER, OrderDate),
    YEAR(OrderDate)
FROM AdventureWorks2022.Sales.SalesOrderHeader;
GO
