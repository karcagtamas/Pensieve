using KarcagS.Common.Tools.Repository;
using Pensieve.DataAccess.Entities.MemoryMaker;

namespace Pensieve.Logic.Services.MemoryMaker.Interfaces;

public interface IMemoryCategoryService : IMapperRepository<MemoryCategory, int>
{
}
