using System.Globalization;
using Microsoft.Data.SqlClient;
using Microsoft.EntityFrameworkCore;

namespace BlazorDashboard.Data;

public sealed class NorthwindTableReader(DashboardDbContext database)
{
    public const int PageSize = 50;

    private static readonly IReadOnlyDictionary<string, string> OrderBy = new Dictionary<string, string>
    {
        ["Categories"] = "[CategoryID]",
        ["CustomerCustomerDemo"] = "[CustomerID], [CustomerTypeID]",
        ["CustomerDemographics"] = "[CustomerTypeID]",
        ["Customers"] = "[CustomerID]",
        ["Employees"] = "[EmployeeID]",
        ["EmployeeTerritories"] = "[EmployeeID], [TerritoryID]",
        ["Order Details"] = "[OrderID], [ProductID]",
        ["Orders"] = "[OrderID]",
        ["Products"] = "[ProductID]",
        ["Region"] = "[RegionID]",
        ["Shippers"] = "[ShipperID]",
        ["Suppliers"] = "[SupplierID]",
        ["Territories"] = "[TerritoryID]"
    };

    public static IEnumerable<string> Tables => OrderBy.Keys.Order(StringComparer.Ordinal);

    public async Task<NorthwindTablePage?> ReadAsync(string table, int offset, CancellationToken cancellationToken)
    {
        if (!OrderBy.TryGetValue(table, out var ordering))
        {
            return null;
        }

        // Both identifiers come from the fixed Northwind table catalogue.
        await using var command = database.Database.GetDbConnection().CreateCommand();
        command.CommandText = $"""
            SELECT * FROM [northwind].[{table}]
            ORDER BY {ordering}
            OFFSET @offset ROWS FETCH NEXT @limit ROWS ONLY;
            """;
        command.Parameters.Add(new SqlParameter("@offset", offset));
        command.Parameters.Add(new SqlParameter("@limit", PageSize + 1));

        await database.Database.OpenConnectionAsync(cancellationToken);
        try
        {
            await using var reader = await command.ExecuteReaderAsync(cancellationToken);
            var columns = Enumerable.Range(0, reader.FieldCount).Select(reader.GetName).ToArray();
            var rows = new List<string?[]>(PageSize);

            while (rows.Count < PageSize && await reader.ReadAsync(cancellationToken))
            {
                var row = new string?[columns.Length];
                for (var column = 0; column < columns.Length; column++)
                {
                    row[column] = reader.GetValue(column) switch
                    {
                        DBNull => null,
                        byte[] binary => FormattableString.Invariant($"Binary data ({binary.Length:N0} bytes)"),
                        DateTime date => date.ToString("yyyy-MM-dd HH:mm:ss", CultureInfo.InvariantCulture),
                        var value => Convert.ToString(value, CultureInfo.InvariantCulture)
                    };
                }

                rows.Add(row);
            }

            var hasMore = await reader.ReadAsync(cancellationToken);
            return new NorthwindTablePage(columns, rows, hasMore);
        }
        finally
        {
            await database.Database.CloseConnectionAsync();
        }
    }
}

public sealed record NorthwindTablePage(string[] Columns, List<string?[]> Rows, bool HasMore);
