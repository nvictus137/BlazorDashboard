CREATE TABLE [northwind].[Customers] (
	"CustomerID" nchar (5) NOT NULL ,
	"CompanyName" nvarchar (40) NOT NULL ,
	"ContactName" nvarchar (30) NULL ,
	"ContactTitle" nvarchar (30) NULL ,
	"Address" nvarchar (60) NULL ,
	"City" nvarchar (15) NULL ,
	"Region" nvarchar (15) NULL ,
	"PostalCode" nvarchar (10) NULL ,
	"Country" nvarchar (15) NULL ,
	"Phone" nvarchar (24) NULL ,
	"Fax" nvarchar (24) NULL ,
	CONSTRAINT "PK_Customers" PRIMARY KEY  CLUSTERED
	(
		"CustomerID"
	)
)
GO

CREATE  INDEX "City" ON [northwind].[Customers]("City")
GO

CREATE  INDEX "CompanyName" ON [northwind].[Customers]("CompanyName")
GO

CREATE  INDEX "PostalCode" ON [northwind].[Customers]("PostalCode")
GO

CREATE  INDEX "Region" ON [northwind].[Customers]("Region")
