
DROP TABLE IF EXISTS fact_sales;
GO

CREATE TABLE fact_sales (
    sales_key INT IDENTITY(1,1) PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    territory_id INT NOT NULL,
    order_date DATE NOT NULL,
    order_qty INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    revenue DECIMAL(12,2) NOT NULL,
    cost DECIMAL(12,2) NOT NULL,
    margin DECIMAL(12,2) NOT NULL
);
GO

INSERT INTO fact_sales (
    customer_id,
    product_id,
    territory_id,
    order_date,
    order_qty,
    unit_price,
    revenue,
    cost,
    margin
)
SELECT
    soh.CustomerID,
    sod.ProductID,
    soh.TerritoryID,
    CAST(soh.OrderDate AS DATE),
    sod.OrderQty,
    sod.UnitPrice,
    (sod.OrderQty * sod.UnitPrice) AS revenue,
    (sod.OrderQty * p.StandardCost) AS cost,
    (sod.OrderQty * sod.UnitPrice) - (sod.OrderQty * p.StandardCost) AS margin
FROM AdventureWorks2022.Sales.SalesOrderHeader soh
JOIN AdventureWorks2022.Sales.SalesOrderDetail sod
    ON soh.SalesOrderID = sod.SalesOrderID
JOIN AdventureWorks2022.Production.Product p
    ON sod.ProductID = p.ProductID;
GO
