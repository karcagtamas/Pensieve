using Pensieve.Logic.Common.Interfaces;
using Pensieve.Logic.Models.MemoryMaker;

namespace Pensieve.Logic.Services.MemoryMaker.Interfaces;

public interface IFileService : IMongoCollectionService<FileDataAccess.Entities.File>
{
    FileDataAccess.Entities.File? GetById(string id);
    string StoreFile(FileModel model);
    List<FileDataAccess.Entities.File> GetByIds(List<string> ids);
    void DeleteByIds(params string[] ids);
}
