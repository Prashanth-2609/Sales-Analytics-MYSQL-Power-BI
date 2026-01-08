DROP TABLE IF EXISTS dim_customer;
GO

CREATE TABLE dim_customer (
    customer_key INT IDENTITY(1,1) PRIMARY KEY,
    customer_id INT NOT NULL,
    customer_name VARCHAR(150),
    customer_type VARCHAR(20)
);
GO

INSERT INTO dim_customer (customer_id, customer_name, customer_type)
SELECT
    c.CustomerID,
    COALESCE(p.FirstName + ' ' + p.LastName, 'Store Customer') AS customer_name,
    CASE
        WHEN c.StoreID IS NOT NULL THEN 'Store'
        ELSE 'Individual'
    END AS customer_type
FROM AdventureWorks2022.Sales.Customer c
LEFT JOIN AdventureWorks2022.Person.Person p
    ON c.PersonID = p.BusinessEntityID;
GO
