namespace BlazorDashboard.Web;

public sealed class NorthwindApiClient(HttpClient httpClient)
{
    public async Task<string[]> GetTablesAsync() =>
        await httpClient.GetFromJsonAsync<string[]>("/northwind/tables")
        ?? throw new HttpRequestException("The API did not return the Northwind table list.");

    public async Task<NorthwindTablePage> GetPageAsync(string table, int offset) =>
        await httpClient.GetFromJsonAsync<NorthwindTablePage>(
            FormattableString.Invariant($"/northwind/tables/{Uri.EscapeDataString(table)}?offset={offset}"))
        ?? throw new HttpRequestException("The API did not return a Northwind table page.");
}

public sealed record NorthwindTablePage(string[] Columns, string?[][] Rows, bool HasMore);
