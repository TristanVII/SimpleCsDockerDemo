# first stage, creates image with the published files
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY . .
RUN dotnet publish "hello-docker.csproj" -o /publish /p:UseAppHost=false

# Uses the first stage published files to run the app
FROM mcr.microsoft.com/dotnet/aspnet:10.0
WORKDIR /app
COPY --from=build /publish .
ENTRYPOINT [ "dotnet", "hello-docker.dll" ]