using MongoDB.Driver;
using Pensieve.FileDataAccess.Configurations;

namespace Pensieve.Logic.Common.Interfaces;

public interface IMongoService
{
    MongoClient GetClient();
    IMongoDatabase GetDatabase();
    MongoConfiguration GetConfiguration(); 
}
