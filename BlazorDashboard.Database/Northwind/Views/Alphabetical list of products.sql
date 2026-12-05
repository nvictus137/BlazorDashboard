create view [northwind].[Alphabetical list of products] AS
SELECT Products.*, Categories.CategoryName
FROM [northwind].[Categories] INNER JOIN [northwind].[Products] ON Categories.CategoryID = Products.CategoryID
WHERE (((Products.Discontinued)=0))
