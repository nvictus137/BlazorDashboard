create view [northwind].[Product Sales for 1997] AS
SELECT Categories.CategoryName, Products.ProductName,
Sum(CONVERT(money,("Order Details".UnitPrice*Quantity*(1-Discount)/100))*100) AS ProductSales
FROM ([northwind].[Categories] INNER JOIN [northwind].[Products] ON Categories.CategoryID = Products.CategoryID)
	INNER JOIN ([northwind].[Orders]
		INNER JOIN [northwind].[Order Details] ON Orders.OrderID = "Order Details".OrderID)
	ON Products.ProductID = "Order Details".ProductID
WHERE (((Orders.ShippedDate) Between '19970101' And '19971231'))
GROUP BY Categories.CategoryName, Products.ProductName
