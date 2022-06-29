using AutoMapper;
using MongoDB.Bson;
using MongoDB.Driver;
using Pensieve.Logic.Common;
using Pensieve.Logic.Common.Interfaces;
using Pensieve.Logic.Models.MemoryMaker;
using Pensieve.Logic.Services.MemoryMaker.Interfaces;

namespace Pensieve.Logic.Services.MemoryMaker;

public class FileService : MongoCollectionService<FileDataAccess.Entities.File>, IFileService
{
    public FileService(IMongoService mongoService, IMapper mapper) : base(mongoService, mapper, (c) => c.Files)
    {
    }

    public string StoreFile(FileModel model)
    {
        return InsertByModel(model);
    }

    public FileDataAccess.Entities.File? GetById(string id)
    {
        return Get(x => x.Id == id);
    }

    public List<FileDataAccess.Entities.File> GetByIds(List<string> ids)
    {
        return GetList(x => ids.Contains(x.Id));
    }

    public void DeleteByIds(params string[] ids)
    {
        Collection.DeleteMany(Builders<FileDataAccess.Entities.File>.Filter.In(x => x.Id, ids.ToList()));
    }
}
