#:sdk Microsoft.NET.Sdk.Web

using System.Net;

var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

var name = WebUtility.HtmlEncode(builder.Configuration["Name"] ?? string.Empty);

app.MapGet("/", () =>
    Results.Content(
    $"""
        <!doctype html>
        <html lang="pl">
        <head><meta charset="utf-8"><title>PJATK</title></head>
        <body>
          <h1>Cześć {name}</br>Witaj w PJATK 😊</h1>
          <h3>Jest godzina {DateTime.Now:HH:mm:ss}</h3>
        </body>
        </html>
        """,
    "text/html; charset=utf-8"));

app.Run();
