CREATE TABLE [northwind].[Orders] (
	"OrderID" "int" IDENTITY (1, 1) NOT NULL ,
	"CustomerID" nchar (5) NULL ,
	"EmployeeID" "int" NULL ,
	"OrderDate" "datetime" NULL ,
	"RequiredDate" "datetime" NULL ,
	"ShippedDate" "datetime" NULL ,
	"ShipVia" "int" NULL ,
	"Freight" "money" NULL CONSTRAINT "DF_Orders_Freight" DEFAULT (0),
	"ShipName" nvarchar (40) NULL ,
	"ShipAddress" nvarchar (60) NULL ,
	"ShipCity" nvarchar (15) NULL ,
	"ShipRegion" nvarchar (15) NULL ,
	"ShipPostalCode" nvarchar (10) NULL ,
	"ShipCountry" nvarchar (15) NULL ,
	CONSTRAINT "PK_Orders" PRIMARY KEY  CLUSTERED
	(
		"OrderID"
	),
	CONSTRAINT "FK_Orders_Customers" FOREIGN KEY
	(
		"CustomerID"
	) REFERENCES [northwind].[Customers] (
		"CustomerID"
	),
	CONSTRAINT "FK_Orders_Employees" FOREIGN KEY
	(
		"EmployeeID"
	) REFERENCES [northwind].[Employees] (
		"EmployeeID"
	),
	CONSTRAINT "FK_Orders_Shippers" FOREIGN KEY
	(
		"ShipVia"
	) REFERENCES [northwind].[Shippers] (
		"ShipperID"
	)
)
GO

CREATE  INDEX "CustomerID" ON [northwind].[Orders]("CustomerID")
GO

CREATE  INDEX "CustomersOrders" ON [northwind].[Orders]("CustomerID")
GO

CREATE  INDEX "EmployeeID" ON [northwind].[Orders]("EmployeeID")
GO

CREATE  INDEX "EmployeesOrders" ON [northwind].[Orders]("EmployeeID")
GO

CREATE  INDEX "OrderDate" ON [northwind].[Orders]("OrderDate")
GO

CREATE  INDEX "ShippedDate" ON [northwind].[Orders]("ShippedDate")
GO

CREATE  INDEX "ShippersOrders" ON [northwind].[Orders]("ShipVia")
GO

CREATE  INDEX "ShipPostalCode" ON [northwind].[Orders]("ShipPostalCode")
