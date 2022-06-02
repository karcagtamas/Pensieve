using Pensieve.Logic.Common.Interfaces;
using Pensieve.Logic.Models.MemoryMaker;

namespace Pensieve.Logic.Services.MemoryMaker.Interfaces;

public interface IFileService : IMongoCollectionService<FileDataAccess.Entities.File>
{
    FileDataAccess.Entities.File? GetByMemoryContent(string id);
    void CreateFile(string id, FileModel model);
}
