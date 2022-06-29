using AutoMapper;
using KarcagS.Common.Tools.HttpInterceptor;
using KarcagS.Common.Tools.Repository;
using KarcagS.Common.Tools.Services;
using Pensieve.DataAccess;
using Pensieve.DataAccess.Entities;
using Pensieve.DataAccess.Entities.MemoryMaker;
using Pensieve.Logic.DTOs.MemoryMaker;
using Pensieve.Logic.Models.MemoryMaker;
using Pensieve.Logic.Services.MemoryMaker.Interfaces;

namespace Pensieve.Logic.Services.MemoryMaker;

public class MemoryService : MapperRepository<Memory, long, string>, IMemoryService
{
    private readonly IFileService fileService;
    private readonly IFileTypeService fileTypeService;

    public MemoryService(DatabaseContext context, ILoggerService loggerService, IUtilsService<string> utilsService, IMapper mapper, IFileService fileService, IFileTypeService fileTypeService) : base(context, loggerService, utilsService, mapper, "Memory")
    {
        this.fileService = fileService;
        this.fileTypeService = fileTypeService;
    }

    public void CreateWithFiles(MemoryModel model)
    {
        var user = Utils.GetCurrentUser<User>();
        var lastOrder = user.Memories.Where(x => x.FilmOrder is not null)
            .OrderBy(x => x.FilmOrder)
            .LastOrDefault();

        if (model.SaveToFilm)
        {
            model.FilmOrder = lastOrder is null 
                ? 1 
                : lastOrder.FilmOrder + 1;
        }

        var id = CreateFromModel(model);
        CreateFiles(id, model.Files, model.Narration);
    }

    public List<MemoryCategoryWrapperDTO> GetCategoryList(string? queryText)
    {
        var user = Utils.GetCurrentUserId();

        if (user is null)
        {
            throw new ServerException("User not found");
        }

        var list = GetList(x => x.OwnerId == user && (queryText == null || x.Title.Contains(queryText))).ToList();

        var mappedList = list.Select(x =>
        {
            var file = x.Files.Where(x => x.IsMain).Select(x => x.File).First();
            var mongoFile = fileService.GetById(file.FileStoreId);

            return new MemoryListDTO
            {
                Id = x.Id,
                Title = x.Title,
                DateTime = x.DateTime,
                Category = Mapper.Map<MemoryCategoryDTO>(x.Category),
                File = Mapper.Map<FileLightDTO>(mongoFile)
            };
        });

        return mappedList
            .GroupBy(m => m.Category.Id)
            .Select(x => new MemoryCategoryWrapperDTO { Category = x.First().Category, Memories = x.OrderBy(m => m.DateTime).ToList() })
            .OrderBy(x => x.Category.Order)
            .ToList();
    }

    private void CreateFiles(long id, List<FileModel> files, FileModel? narration)
    {
        var user = Utils.GetCurrentUserId();

        if (user == null)
        {
            throw new ServerException("User not found");
        }

        if (files.Count == 0)
        {
            throw new ServerException("At least one file is required");
        }

        var types = fileTypeService.GetAll();

        if (files.Any(f => !types.First(x => x.Id == f.TypeId).Extensions.Select(x => x.MimeType).Contains(f.MimeType)))
        {
            throw new ServerException("Wrong file type");
        }

        for (int i = 0; i < files.Count; i++)
        {
            var file = files[i];
            CreateFile(file, id, user, i == 0);
        }

        if (narration is not null)
        {
            CreateFile(narration, id, user, false, true);
        }
    }

    private void CreateFile(FileModel file, long memoryId, string userId, bool isMain = false, bool isNarration = false)
    {
        var objId = fileService.StoreFile(file);

        var content = new FileContent
        {
            Id = Guid.NewGuid().ToString(),
            TypeId = file.TypeId,
            CreatorId = userId,
            Creation = DateTime.Now,
            FileStoreId = objId,
        };
        Context.Set<FileContent>().Add(content);


        var mapping = new MemoryFile
        {
            File = content,
            MemoryId = memoryId,
            IsNarration = isNarration,
            IsMain = isMain
        };
        Context.Set<MemoryFile>().Add(mapping);

        Persist();
    }

    public List<FileDTO> GetFiles(long id)
    {
        var memory = Get(id);
        var files = Mapper.Map<List<FileHeaderDTO>>(memory.Files);
        var mongoFiles = fileService.GetByIds(files.Select(x => x.FileStoreId).ToList());

        return mongoFiles.Select(m => new FileDTO(m, files.First(x => x.FileStoreId == m.Id))).ToList();
    }

    public FileDTO GetFile(long id, string contentId)
    {
        var content = Context.Set<MemoryFile>().Find(id, contentId);
        var file = Mapper.Map<FileHeaderDTO>(content);

        if (content is null)
        {
            throw new ServerException("Memory file not found.");
        }

        var mongoFile = fileService.GetById(file.FileStoreId);

        if (mongoFile is null)
        {
            throw new ServerException("File not found.");
        }

        return new FileDTO(mongoFile, file);
    }

    public FileDTO GetFile(string id)
    {
        var header = Context.Set<MemoryFile>().FirstOrDefault(x => x.File.FileStoreId == id);

        if (header is null)
        {
            throw new ServerException("File not found.");
        }

        var mongoFile = fileService.GetById(id);

        if (mongoFile is null)
        {
            throw new ServerException("File content not found.");
        }

        return new FileDTO(mongoFile, Mapper.Map<FileHeaderDTO>(header));
    }

    public List<MemoryDecadeWrapperDTO> GetDecadeList(string? queryText)
    {
        var user = Utils.GetCurrentUser<User>();

        if (user is null)
        {
            throw new ServerException("User not found.");
        }

        var startYear = user.BirthDay.Year;
        var endYear = DateTime.Now.Year;
        var width = endYear - startYear;
        var result = new List<MemoryDecadeWrapperDTO>();

        int decades = width / 10;
        int current = 0;
        do
        {
            var list = GetList(x => x.OwnerId == user.Id && (queryText == null || x.Title.Contains(queryText)) && x.DateTime.Year >= startYear + 10 * current && x.DateTime.Year < startYear + 10 * (current + 1)).ToList();

            var mappedList = list.Select(x =>
            {
                var file = x.Files.Where(x => x.IsMain).Select(x => x.File).First();
                var mongoFile = fileService.GetById(file.FileStoreId);

                return new MemoryListDTO
                {
                    Id = x.Id,
                    Title = x.Title,
                    DateTime = x.DateTime,
                    Category = Mapper.Map<MemoryCategoryDTO>(x.Category),
                    File = Mapper.Map<FileLightDTO>(mongoFile)
                };
            });

            result.Add(new MemoryDecadeWrapperDTO
            {
                Decade = new MemoryDecadeDTO
                {
                    Number = current,
                    Title = $"{current * 10} - {(current + 1) * 10}"
                },
                Memories = mappedList.ToList()
            });
            current++;
        } while (current <= decades);

        return result.Where(x => x.Memories.Count > 0)
            .OrderByDescending(x => x.Decade.Number)
            .ToList();
    }

    public override void Delete(Memory entity, bool doPersist = true)
    {
        var files = entity.Files
            .Select(x => x.File)
            .ToList();

        base.Delete(entity, doPersist);

        fileService.DeleteByIds(files.Select(x => x.FileStoreId).ToArray());

        files.ForEach(x => Context.Set<FileContent>().RemoveRange(files));
        Context.SaveChanges();
    }
}
