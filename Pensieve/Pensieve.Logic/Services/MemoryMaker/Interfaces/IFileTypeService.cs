using KarcagS.Common.Tools.Repository;
using Pensieve.DataAccess.Entities.MemoryMaker;

namespace Pensieve.Logic.Services.MemoryMaker.Interfaces;

public interface IFileTypeService : IMapperRepository<FileType, int>
{
}
