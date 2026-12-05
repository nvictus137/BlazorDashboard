create view [northwind].[Products Above Average Price] AS
SELECT Products.ProductName, Products.UnitPrice
FROM [northwind].[Products]
WHERE Products.UnitPrice>(SELECT AVG(UnitPrice) From [northwind].[Products])
--ORDER BY Products.UnitPrice DESC
