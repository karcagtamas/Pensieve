using KarcagS.Common.Tools.Repository;
using Pensieve.DataAccess.Entities.Memories;
using Pensieve.Logic.DTOs.MemoryMaker;
using Pensieve.Logic.Models.MemoryMaker;

namespace Pensieve.Logic.Services.MemoryMaker.Interfaces;

public interface IMemoryService : IMapperRepository<Memory, long>
{
    void CreateWithFiles(MemoryModel model);
    List<MemoryCategoryWrapperDTO> GetCategoryList(string? queryText);
    List<MemoryDecadeWrapperDTO> GetDecadeList(string? queryText);
    List<FileDTO> GetFiles(long id);
    FileDTO GetFile(long id, string contentId);
    FileDTO GetFile(string id);
    IEnumerable<MemoryListDTO> ExtractMemoryList(IEnumerable<Memory> memories);
}
