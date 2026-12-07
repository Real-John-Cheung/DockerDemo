FROM mcr.microsoft.com/dotnet/aspnet:10.0.12
WORKDIR /app
COPY . .
RUN dotnet publish -c Release -o out
EXPOSE 8080
ENTRYPOINT ["dotnet", "out/DockerDemo.dll"]