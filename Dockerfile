# ---- build stage: SDK image compiles the single-file app ----
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY hello.cs .
# File-based apps publish as Native AOT by default; build a regular (JIT) app instead
RUN dotnet publish hello.cs -c Release -o /out -p:PublishAot=false

# ---- runtime stage: small ASP.NET runtime image ----
FROM mcr.microsoft.com/dotnet/aspnet:10.0
WORKDIR /app
COPY --from=build /out .

# Defaults - override with: docker run -e Name=... -e TZ=...
ENV TZ=Europe/Warsaw

# aspnet image listens on 8080 (ASPNETCORE_HTTP_PORTS) and provides a non-root user
EXPOSE 8080
USER $APP_UID

ENTRYPOINT ["dotnet", "hello.dll"]
