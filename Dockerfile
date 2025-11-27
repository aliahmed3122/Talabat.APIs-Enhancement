# See https://aka.ms/customizecontainer to learn how to customize your debug container and how Visual Studio uses this Dockerfile to build your images for faster debugging.

# Base stage for building the application
FROM mcr.microsoft.com/dotnet/sdk:6.0 AS build
WORKDIR /src

# Copy solution file
COPY ["Talabat.APIs.sln", "."]

# Copy project files
COPY ["Talabat.APIs/Talabat.APIs.csproj", "Talabat.APIs/"]
COPY ["Talabat.Core/Talabat.Core.csproj", "Talabat.Core/"]
COPY ["Talabat.Repository/Talabat.Repository.csproj", "Talabat.Repository/"]
COPY ["Talabat.Services/Talabat.Services.csproj", "Talabat.Services/"]

# Restore dependencies
RUN dotnet restore "Talabat.APIs/Talabat.APIs.csproj"

# Copy the rest of the source code
COPY . .

# Build the application
WORKDIR "/src/Talabat.APIs"
RUN dotnet build "Talabat.APIs.csproj" -c Release -o /app/build

# Publish the application
FROM build AS publish
RUN dotnet publish "Talabat.APIs.csproj" -c Release -o /app/publish /p:UseAppHost=false

# Final stage for running the application
FROM mcr.microsoft.com/dotnet/aspnet:6.0 AS final
WORKDIR /app
EXPOSE 80
EXPOSE 443
COPY --from=publish /app/publish .
ENTRYPOINT ["dotnet", "Talabat.APIs.dll"]
