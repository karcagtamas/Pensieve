using AutoMapper;
using KarcagS.Common.Tools.Repository;
using KarcagS.Common.Tools.Services;
using Pensieve.DataAccess;
using Pensieve.DataAccess.Entities.MemoryMaker;
using Pensieve.Logic.Models.MemoryMaker;
using Pensieve.Logic.Services.MemoryMaker.Interfaces;

namespace Pensieve.Logic.Services.MemoryMaker;

public class MemoryService : MapperRepository<Memory, long, string>, IMemoryService
{
    private readonly IFileService fileService;

    public MemoryService(DatabaseContext context, ILoggerService loggerService, IUtilsService<string> utilsService, IMapper mapper, IFileService fileService) : base(context, loggerService, utilsService, mapper, "Memory")
    {
        this.fileService = fileService;
    }

    public void CreateWithFiles(MemoryModel model)
    {
        var id = CreateFromModel(model);
        CreateFiles(id, new List<FileModel> { model.File });
    }

    public void CreateFiles(long id, List<FileModel> files)
    {
        var user = Utils.GetCurrentUserId();
        
        if (user == null)
        {
            return;
        }

        if (files.Count == 0)
        {
            return;
        }

        files.ForEach(x =>
        {
            var content = new FileContent
            {
                Id = Guid.NewGuid().ToString(),
                TypeId = x.TypeId,
                CreatorId = user,
                Creation = DateTime.Now
            };
            Context.Set<FileContent>().Add(content);
            

            var mapping = new MemoryFile
            {
                File = content,
                MemoryId = id
            };
            Context.Set<MemoryFile>().Add(mapping);

            Persist();

            fileService.CreateFile(content.Id, x);
        });

    }
}
