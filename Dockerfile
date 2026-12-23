FROM mcr.microsoft.com/dotnet/sdk:10.0-noble AS build
WORKDIR /src

COPY nuget.config ./
COPY Tablerito/Tablerito.csproj Tablerito/
RUN dotnet restore Tablerito/Tablerito.csproj

COPY Tablerito/ Tablerito/
RUN dotnet publish Tablerito/Tablerito.csproj -c Release --no-restore -o /app/publish

FROM mcr.microsoft.com/dotnet/aspnet:10.0-noble AS runtime
WORKDIR /app

COPY --from=build /app/publish .
RUN mkdir -p /app/attachments && chown -R app:app /app

USER app
EXPOSE 8080
CMD ["dotnet", "Tablerito.dll"]
