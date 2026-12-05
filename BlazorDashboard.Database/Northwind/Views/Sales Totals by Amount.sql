create view [northwind].[Sales Totals by Amount] AS
SELECT "Order Subtotals".Subtotal AS SaleAmount, Orders.OrderID, Customers.CompanyName, Orders.ShippedDate
FROM 	[northwind].[Customers] INNER JOIN
		([northwind].[Orders] INNER JOIN [northwind].[Order Subtotals] ON Orders.OrderID = "Order Subtotals".OrderID)
	ON Customers.CustomerID = Orders.CustomerID
WHERE ("Order Subtotals".Subtotal >2500) AND (Orders.ShippedDate BETWEEN '19970101' And '19971231')
