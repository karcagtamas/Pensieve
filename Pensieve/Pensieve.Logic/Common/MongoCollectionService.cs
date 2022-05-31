using MongoDB.Driver;
using Pensieve.FileDataAccess.Configurations;
using Pensieve.FileDataAccess.Entities;
using Pensieve.Logic.Common.Interfaces;
using System.Linq.Expressions;

namespace Pensieve.Logic.Common;

public class MongoCollectionService<T> : IMongoCollectionService<T> where T : IMongoEntity
{
    protected readonly IMongoService MongoService;
    protected readonly IMongoCollection<T> Collection;

    public MongoCollectionService(IMongoService mongoService, Func<MongoCollectionConfiguration, string> collectionNameGetter)
    {
        MongoService = mongoService;
        Collection = mongoService.GetDatabase().GetCollection<T>(collectionNameGetter(mongoService.GetConfiguration().CollectionNames));
    }

    public List<T> Get()
    {
        return Collection.Find(x => true).ToList();
    }

    public T? Get(string id)
    {
        return Collection.Find(x => x.Id == id).FirstOrDefault();
    }

    public T? Get(Expression<Func<T, bool>> where)
    {
        return Collection.Find(where).FirstOrDefault();
    }
}
