CREATE TABLE [northwind].[CustomerDemographics]
	([CustomerTypeID] [nchar] (10) NOT NULL ,
	[CustomerDesc] [ntext] NULL
)  ON [PRIMARY]
GO

ALTER TABLE [northwind].[CustomerDemographics]
	ADD CONSTRAINT [PK_CustomerDemographics] PRIMARY KEY  NONCLUSTERED
	(
		[CustomerTypeID]
	) ON [PRIMARY]
