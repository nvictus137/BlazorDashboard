create procedure [northwind].[Ten Most Expensive Products] AS
SET ROWCOUNT 10
SELECT Products.ProductName AS TenMostExpensiveProducts, Products.UnitPrice
FROM [northwind].[Products]
ORDER BY Products.UnitPrice DESC
