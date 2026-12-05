CREATE PROCEDURE [northwind].[CustOrdersOrders] @CustomerID nchar(5)
AS
SELECT OrderID,
	OrderDate,
	RequiredDate,
	ShippedDate
FROM [northwind].[Orders]
WHERE CustomerID = @CustomerID
ORDER BY OrderID
