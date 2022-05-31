using Microsoft.Extensions.Options;
using MongoDB.Driver;
using Pensieve.FileDataAccess.Configurations;
using Pensieve.Logic.Common.Interfaces;

namespace Pensieve.Logic.Common;

public class MongoService : IMongoService
{
    private readonly MongoConfiguration configuration;
    private readonly MongoClient client;
    private readonly IMongoDatabase database;

    public MongoService(IOptions<MongoConfiguration> configurationOptions)
    {
        configuration = configurationOptions.Value;
        client = new MongoClient(configuration.ConnectionString);
        database = client.GetDatabase(configuration.DatabaseName);
    }

    public MongoClient GetClient()
    {
        return client;
    }

    public MongoConfiguration GetConfiguration()
    {
        return configuration;
    }

    public IMongoDatabase GetDatabase()
    {
        return database;
    }
}
