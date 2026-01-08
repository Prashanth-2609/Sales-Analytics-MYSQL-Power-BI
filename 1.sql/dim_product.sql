-- dim_product.sql
-- Product dimension

DROP TABLE IF EXISTS dim_product;
GO

CREATE TABLE dim_product (
    product_key INT IDENTITY(1,1) PRIMARY KEY,
    product_id INT NOT NULL,
    product_name VARCHAR(150),
    product_category VARCHAR(100),
    standard_cost DECIMAL(10,2),
    list_price DECIMAL(10,2)
);
GO

INSERT INTO dim_product (
    product_id,
    product_name,
    product_category,
    standard_cost,
    list_price
)
SELECT
    p.ProductID,
    p.Name,
    pc.Name AS product_category,
    p.StandardCost,
    p.ListPrice
FROM AdventureWorks2022.Production.Product p
LEFT JOIN AdventureWorks2022.Production.ProductSubcategory ps
    ON p.ProductSubcategoryID = ps.ProductSubcategoryID
LEFT JOIN AdventureWorks2022.Production.ProductCategory pc
    ON ps.ProductCategoryID = pc.ProductCategoryID;
GO
