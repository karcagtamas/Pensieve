using KarcagS.Common.Tools.Repository;
using Pensieve.DataAccess.Entities.MemoryMaker;
using Pensieve.Logic.DTOs.MemoryMaker;
using Pensieve.Logic.Models.MemoryMaker;

namespace Pensieve.Logic.Services.MemoryMaker.Interfaces;

public interface IMemoryService : IMapperRepository<Memory, long>
{
    void CreateWithFiles(MemoryModel model);
    List<MemoryCategoryWrapperDTO> GetCategoryList();
    List<MemoryDecadeWrapperDTO> GetDecadeList();
    List<FileDTO> GetFiles(long id);
    FileDTO GetFile(long id, string contentId);
    FileDTO GetFile(string id);
}
