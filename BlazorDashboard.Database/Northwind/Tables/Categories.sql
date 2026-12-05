CREATE TABLE [northwind].[Categories] (
	"CategoryID" "int" IDENTITY (1, 1) NOT NULL ,
	"CategoryName" nvarchar (15) NOT NULL ,
	"Description" "ntext" NULL ,
	"Picture" "image" NULL ,
	CONSTRAINT "PK_Categories" PRIMARY KEY  CLUSTERED
	(
		"CategoryID"
	)
)
GO

CREATE  INDEX "CategoryName" ON [northwind].[Categories]("CategoryName")
