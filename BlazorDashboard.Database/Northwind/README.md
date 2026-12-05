# Northwind sample

The Database project deploys Northwind tables, views, and stored procedures to the
`northwind` schema in the target database. For example, query
`[northwind].[Orders]` or execute `[northwind].[CustOrderHist]`.

Set the DACPAC publish variable `SeedNorthwind=true` to load the sample rows
into an empty Northwind schema. The seed skips a schema with existing sample-table
rows. The variable defaults to `false`.

Adapted from the [Microsoft SQL Server Northwind sample](https://github.com/microsoft/sql-server-samples/blob/master/samples/databases/northwind-pubs/instnwnd.sql).
The [Microsoft sample license](LICENSE.txt) applies to the adapted scripts.
