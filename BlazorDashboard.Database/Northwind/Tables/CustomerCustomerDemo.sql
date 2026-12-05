CREATE TABLE [northwind].[CustomerCustomerDemo]
	([CustomerID] nchar (5) NOT NULL,
	[CustomerTypeID] [nchar] (10) NOT NULL
) ON [PRIMARY]
GO

ALTER TABLE [northwind].[CustomerCustomerDemo]
	ADD CONSTRAINT [PK_CustomerCustomerDemo] PRIMARY KEY  NONCLUSTERED
	(
		[CustomerID],
		[CustomerTypeID]
	) ON [PRIMARY]
GO

ALTER TABLE [northwind].[CustomerCustomerDemo]
	ADD CONSTRAINT [FK_CustomerCustomerDemo] FOREIGN KEY
	(
		[CustomerTypeID]
	) REFERENCES [northwind].[CustomerDemographics] (
		[CustomerTypeID]
	)
GO

ALTER TABLE [northwind].[CustomerCustomerDemo]
	ADD CONSTRAINT [FK_CustomerCustomerDemo_Customers] FOREIGN KEY
	(
		[CustomerID]
	) REFERENCES [northwind].[Customers] (
		[CustomerID]
	)
