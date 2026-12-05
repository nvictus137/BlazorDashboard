create view [northwind].[Category Sales for 1997] AS
SELECT "Product Sales for 1997".CategoryName, Sum("Product Sales for 1997".ProductSales) AS CategorySales
FROM [northwind].[Product Sales for 1997]
GROUP BY "Product Sales for 1997".CategoryName
