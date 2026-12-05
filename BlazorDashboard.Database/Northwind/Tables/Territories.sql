CREATE TABLE [northwind].[Territories]
	([TerritoryID] [nvarchar] (20) NOT NULL ,
	[TerritoryDescription] [nchar] (50) NOT NULL ,
        [RegionID] [int] NOT NULL
) ON [PRIMARY]
GO

ALTER TABLE [northwind].[Territories]
	ADD CONSTRAINT [PK_Territories] PRIMARY KEY  NONCLUSTERED
	(
		[TerritoryID]
	)  ON [PRIMARY]
GO

ALTER TABLE [northwind].[Territories]
	ADD CONSTRAINT [FK_Territories_Region] FOREIGN KEY
	(
		[RegionID]
	) REFERENCES [northwind].[Region] (
		[RegionID]
	)
