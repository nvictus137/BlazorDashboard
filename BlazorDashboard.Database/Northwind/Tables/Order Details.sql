CREATE TABLE [northwind].[Order Details] (
	"OrderID" "int" NOT NULL ,
	"ProductID" "int" NOT NULL ,
	"UnitPrice" "money" NOT NULL CONSTRAINT "DF_Order_Details_UnitPrice" DEFAULT (0),
	"Quantity" "smallint" NOT NULL CONSTRAINT "DF_Order_Details_Quantity" DEFAULT (1),
	"Discount" "real" NOT NULL CONSTRAINT "DF_Order_Details_Discount" DEFAULT (0),
	CONSTRAINT "PK_Order_Details" PRIMARY KEY  CLUSTERED
	(
		"OrderID",
		"ProductID"
	),
	CONSTRAINT "FK_Order_Details_Orders" FOREIGN KEY
	(
		"OrderID"
	) REFERENCES [northwind].[Orders] (
		"OrderID"
	),
	CONSTRAINT "FK_Order_Details_Products" FOREIGN KEY
	(
		"ProductID"
	) REFERENCES [northwind].[Products] (
		"ProductID"
	),
	CONSTRAINT "CK_Discount" CHECK (Discount >= 0 and (Discount <= 1)),
	CONSTRAINT "CK_Quantity" CHECK (Quantity > 0),
	CONSTRAINT "CK_UnitPrice" CHECK (UnitPrice >= 0)
)
GO

CREATE  INDEX "OrderID" ON [northwind].[Order Details]("OrderID")
GO

CREATE  INDEX "OrdersOrder_Details" ON [northwind].[Order Details]("OrderID")
GO

CREATE  INDEX "ProductID" ON [northwind].[Order Details]("ProductID")
GO

CREATE  INDEX "ProductsOrder_Details" ON [northwind].[Order Details]("ProductID")
