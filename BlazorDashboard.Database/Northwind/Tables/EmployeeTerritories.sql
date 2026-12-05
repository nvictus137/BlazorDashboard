CREATE TABLE [northwind].[EmployeeTerritories]
	([EmployeeID] [int] NOT NULL,
	[TerritoryID] [nvarchar] (20) NOT NULL
) ON [PRIMARY]
GO

ALTER TABLE [northwind].[EmployeeTerritories]
	ADD CONSTRAINT [PK_EmployeeTerritories] PRIMARY KEY  NONCLUSTERED
	(
		[EmployeeID],
		[TerritoryID]
	) ON [PRIMARY]
GO

ALTER TABLE [northwind].[EmployeeTerritories]
	ADD CONSTRAINT [FK_EmployeeTerritories_Employees] FOREIGN KEY
	(
		[EmployeeID]
	) REFERENCES [northwind].[Employees] (
		[EmployeeID]
	)
GO

ALTER TABLE [northwind].[EmployeeTerritories]
	ADD CONSTRAINT [FK_EmployeeTerritories_Territories] FOREIGN KEY
	(
		[TerritoryID]
	) REFERENCES [northwind].[Territories] (
		[TerritoryID]
	)
