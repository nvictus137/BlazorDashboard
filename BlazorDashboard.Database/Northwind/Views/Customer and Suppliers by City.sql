create view [northwind].[Customer and Suppliers by City] AS
SELECT City, CompanyName, ContactName, 'Customers' AS Relationship
FROM [northwind].[Customers]
UNION SELECT City, CompanyName, ContactName, 'Suppliers'
FROM [northwind].[Suppliers]
--ORDER BY City, CompanyName
