FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src

# Copy only the project file first for better layer caching
COPY ["Ritma.Api.csproj", "./"]
RUN dotnet restore "Ritma.Api.csproj"

# Copy the rest of the source code
COPY . .

# Publish the application
RUN dotnet publish "Ritma.Api.csproj" -c Release -o /app/publish --no-restore

# Runtime image
FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS base
WORKDIR /app
EXPOSE 8080
ENV ASPNETCORE_URLS=http://+:8080

COPY --from=build /app/publish .

ENTRYPOINT ["dotnet", "Ritma.Api.dll"]
