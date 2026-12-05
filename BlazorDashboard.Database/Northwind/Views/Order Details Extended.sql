create view [northwind].[Order Details Extended] AS
SELECT "Order Details".OrderID, "Order Details".ProductID, Products.ProductName,
	"Order Details".UnitPrice, "Order Details".Quantity, "Order Details".Discount,
	(CONVERT(money,("Order Details".UnitPrice*Quantity*(1-Discount)/100))*100) AS ExtendedPrice
FROM [northwind].[Products] INNER JOIN [northwind].[Order Details] ON Products.ProductID = "Order Details".ProductID
--ORDER BY "Order Details".OrderID
