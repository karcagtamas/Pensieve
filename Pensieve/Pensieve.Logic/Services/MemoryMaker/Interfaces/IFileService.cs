using Pensieve.Logic.Common.Interfaces;

namespace Pensieve.Logic.Services.MemoryMaker.Interfaces;

public interface IFileService : IMongoCollectionService<FileDataAccess.Entities.File>
{
    FileDataAccess.Entities.File? GetByMemoryContent(string id);
}
