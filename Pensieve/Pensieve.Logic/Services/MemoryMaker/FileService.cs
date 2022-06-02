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

    public void CreateFile(string id, FileModel model)
    {
        var entity = Mapper.Map<FileDataAccess.Entities.File>(model);
        entity.EntityId = id;
        Insert(entity);
    }

    public FileDataAccess.Entities.File? GetByMemoryContent(string id)
    {
        return Get(x => x.EntityId == id);
    }
}
