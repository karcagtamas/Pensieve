using AutoMapper;
using KarcagS.Common.Tools.Mongo;
using Pensieve.FileDataAccess.Configurations;
using Pensieve.Logic.Models.MemoryMaker;
using Pensieve.Logic.Services.MemoryMaker.Interfaces;

namespace Pensieve.Logic.Services.MemoryMaker;

public class FileService : MongoCollectionService<FileDataAccess.Entities.File, CollectionConfiguration>, IFileService
{
    public FileService(IMongoService<CollectionConfiguration> mongoService, IMapper mapper) : base(mongoService, mapper, (conf) => conf.Files)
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
}
