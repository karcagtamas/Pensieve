using KarcagS.Common.Tools.Repository;
using Pensieve.DataAccess.Entities;
using Pensieve.DataAccess.Entities.Memories;
using Pensieve.Logic.DTOs.MemoryMaker;
using Pensieve.Logic.Models.MemoryMaker;

namespace Pensieve.Logic.Services.MemoryMaker.Interfaces;

public interface ITimelineService : IMapperRepository<Timeline, int>
{
    TimelineDTO GetWithFiles(int id);
    void AddMemory(MemoryModel model);
    List<TimelineLightDTO> GetByUser();
    void CreateInitialUserTimeline(User user, string title = "My");
    bool HasPrivate();
    void CreateByCategory(TimelineModel model);
}
