using AutoMapper;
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

    public FileDataAccess.Entities.File? GetByMemoryContent(string id)
    {
        return Get(x => x.Id == id);
    }
}
