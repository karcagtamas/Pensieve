FROM mcr.microsoft.com/dotnet/aspnet:6.0 as base
WORKDIR /app
EXPOSE 8080
EXPOSE 8081

RUN apt-get update && apt-get install -y libgdiplus && apt-get install -y ffmpeg

FROM mcr.microsoft.com/dotnet/sdk:6.0 as build
WORKDIR /src

COPY Pensieve/*.sln . 
COPY Pensieve/Pensieve/*.csproj ./Pensieve/
COPY Pensieve/Pensieve.Logic/*.csproj ./Pensieve.Logic/
COPY Pensieve/Pensieve.DataAccess/*.csproj ./Pensieve.DataAccess/
COPY Pensieve/Pensieve.FileDataAccess/*.csproj ./Pensieve.FileDataAccess/
COPY Pensieve/Pensieve.VideoMaker/*.csproj ./Pensieve.VideoMaker/

RUN dotnet restore

COPY Pensieve/Pensieve/. ./Pensieve/
COPY Pensieve/Pensieve.Logic/. ./Pensieve.Logic/
COPY Pensieve/Pensieve.DataAccess/. ./Pensieve.DataAccess/
COPY Pensieve/Pensieve.FileDataAccess/. ./Pensieve.FileDataAccess/
COPY Pensieve/Pensieve.VideoMaker/. ./Pensieve.VideoMaker/

WORKDIR /src/Pensieve

RUN dotnet build -c Release -o /app/build

FROM build AS publish
RUN dotnet publish "Pensieve.csproj" -c Release -o /app/publish

FROM base AS final
WORKDIR /app
COPY --from=publish /app/publish .
ENTRYPOINT ["dotnet", "Pensieve.dll", "--urls", "http://0.0.0.0:8080"]
