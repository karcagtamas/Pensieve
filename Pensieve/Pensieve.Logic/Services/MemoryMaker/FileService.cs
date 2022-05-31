using Pensieve.Logic.Common;
using Pensieve.Logic.Common.Interfaces;
using Pensieve.Logic.Services.MemoryMaker.Interfaces;

namespace Pensieve.Logic.Services.MemoryMaker;

public class FileService : MongoCollectionService<FileDataAccess.Entities.File>, IFileService
{
    public FileService(IMongoService mongoService) : base(mongoService, (c) => c.Files)
    {

    }

    public FileDataAccess.Entities.File? GetByMemoryContent(string id)
    {
        return Get(x => x.EntityId == id);
    }
}
