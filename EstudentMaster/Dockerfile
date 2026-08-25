FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src

COPY ["EstudentMaster.csproj", "./"]
RUN dotnet restore "EstudentMaster.csproj"

COPY . .
RUN dotnet publish "EstudentMaster.csproj" -c Release -o /app/publish /p:UseAppHost=false

FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS final
WORKDIR /app

ENV ASPNETCORE_URLS=http://+:8080
EXPOSE 8080

RUN mkdir -p /app/data
COPY --from=build /app/publish .

ENTRYPOINT ["dotnet", "EstudentMaster.dll"]
