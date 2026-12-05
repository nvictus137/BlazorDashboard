using BlazorDashboard.Data;
using Microsoft.EntityFrameworkCore;

var builder = WebApplication.CreateBuilder(args);

// Add service defaults & Aspire client integrations.
builder.AddServiceDefaults();

// Add services to the container.
builder.Services.AddProblemDetails();
builder.Services.AddScoped<NorthwindTableReader>();

// Learn more about configuring OpenAPI at https://aka.ms/aspnet/openapi
builder.Services.AddOpenApi();

builder.Services.AddDbContext<DashboardDbContext>(options => options.UseSqlServer(
    builder.Configuration.GetConnectionString("Dashboard")
    ?? throw new InvalidOperationException("Configure the Dashboard SQL Server connection string.")));

var app = builder.Build();

// Configure the HTTP request pipeline.
app.UseExceptionHandler();

if (app.Environment.IsDevelopment())
{
    app.MapOpenApi();
}

string[] summaries = ["Freezing", "Bracing", "Chilly", "Cool", "Mild", "Warm", "Balmy", "Hot", "Sweltering", "Scorching"];

app.MapGet("/", () => "API service is running. Navigate to /weatherforecast to see sample data.");

app.MapGet("/weatherforecast", () =>
{
    var forecast = Enumerable.Range(1, 5).Select(index =>
        new WeatherForecast
        (
            DateOnly.FromDateTime(DateTime.Now.AddDays(index)),
            Random.Shared.Next(-20, 55),
            summaries[Random.Shared.Next(summaries.Length)]
        ))
        .ToArray();
    return forecast;
})
.WithName("GetWeatherForecast");

app.MapGet("/orders", (DashboardDbContext database, CancellationToken cancellationToken) =>
    database.GetOrdersAsync(cancellationToken))
    .WithName("GetOrders");

app.MapGet("/northwind/tables", () => NorthwindTableReader.Tables);

app.MapGet("/northwind/tables/{table}", async (
    string table, int? offset, NorthwindTableReader reader, CancellationToken cancellationToken) =>
{
    var start = offset ?? 0;
    if (start < 0 || start > int.MaxValue - NorthwindTableReader.PageSize)
    {
        return Results.BadRequest("Offset is out of range.");
    }

    var page = await reader.ReadAsync(table, start, cancellationToken);
    return page is null ? Results.NotFound() : Results.Ok(page);
});

app.MapDefaultEndpoints();

app.Run();

record WeatherForecast(DateOnly Date, int TemperatureC, string? Summary)
{
    public int TemperatureF => 32 + (int)(TemperatureC / 0.5556);
}
