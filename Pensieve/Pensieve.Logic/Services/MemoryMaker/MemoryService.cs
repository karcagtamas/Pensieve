using AutoMapper;
using KarcagS.Common.Helpers;
using KarcagS.Common.Tools.HttpInterceptor;
using KarcagS.Common.Tools.Repository;
using KarcagS.Common.Tools.Services;
using KarcagS.Shared.Helpers;
using Pensieve.DataAccess;
using Pensieve.DataAccess.Entities;
using Pensieve.DataAccess.Entities.Memories;
using Pensieve.Logic.DTOs.MemoryMaker;
using Pensieve.Logic.Models.MemoryMaker;
using Pensieve.Logic.Services.Interfaces;
using Pensieve.Logic.Services.MemoryMaker.Interfaces;

namespace Pensieve.Logic.Services.MemoryMaker;

public class MemoryService : MapperRepository<Memory, long, string>, IMemoryService
{
    private readonly IFileService fileService;
    private readonly IFileTypeService fileTypeService;
    private readonly IUserService userService;

    public MemoryService(DatabaseContext context, ILoggerService loggerService, IUtilsService<string> utilsService, IMapper mapper, IFileService fileService, IFileTypeService fileTypeService, IUserService userService) : base(context, loggerService, utilsService, mapper, "Memory")
    {
        this.fileService = fileService;
        this.fileTypeService = fileTypeService;
        this.userService = userService;
    }

    public void CreateWithFiles(MemoryModel model)
    {
        var user = Utils.GetCurrentUser<User>();
        var lastOrder = user.CreatedMemories.Where(x => x.FilmOrder is not null)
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

        if (model.SaveToFilm && user.HasActualFilm)
        {
            user.HasActualFilm = false;
            userService.Update(user);
        }
    }

    public List<MemoryCategoryWrapperDTO> GetCategoryList(string? queryText)
    {
        var user = ObjectHelper.OrElseThrow(Utils.GetCurrentUserId(), () => new ServerException("User not found"));

        var list = GetList(x => x.CreatorId == user && (queryText == null || x.Title.Contains(queryText))).ToList();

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

    public List<FileDTO> GetFiles(long id)
    {
        var memory = Get(id);
        var files = Mapper.Map<List<FileHeaderDTO>>(memory.Files);
        var mongoFiles = fileService.GetByIds(files.Select(x => x.FileStoreId).ToList());

        return mongoFiles.Select(m => new FileDTO(m, files.First(x => x.FileStoreId == m.Id))).ToList();
    }

    public FileDTO GetFile(long id, string contentId)
    {
        var content = ObjectHelper.OrElseThrow(Context.Set<MemoryFile>().Find(id, contentId), () => new ServerException("Memory file not found"));
        var file = Mapper.Map<FileHeaderDTO>(content);

        var mongoFile = ObjectHelper.OrElseThrow(fileService.GetById(file.FileStoreId), () => new ServerException("File not found"));

        return new FileDTO(mongoFile, file);
    }

    public FileDTO GetFile(string id)
    {
        var header = ObjectHelper.OrElseThrow(Context.Set<MemoryFile>().FirstOrDefault(x => x.File.FileStoreId == id), () => new ServerException("File not found"));

        var mongoFile = ObjectHelper.OrElseThrow(fileService.GetById(id), () => new ServerException("File not found"));

        return new FileDTO(mongoFile, Mapper.Map<FileHeaderDTO>(header));
    }

    public List<MemoryDecadeWrapperDTO> GetDecadeList(string? queryText)
    {
        var user = ObjectHelper.OrElseThrow(Utils.GetCurrentUser<User>(), () => new ServerException("User not found"));

        var startYear = user.BirthDay.Year;
        var endYear = DateTime.Now.Year;
        var width = endYear - startYear;
        var result = new List<MemoryDecadeWrapperDTO>();

        int decades = width / 10;
        int current = 0;
        do
        {
            var list = GetList(x => x.CreatorId == user.Id && (queryText == null || x.Title.Contains(queryText)) && x.DateTime.Year >= startYear + 10 * current && x.DateTime.Year < startYear + 10 * (current + 1)).ToList();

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

    public override void DeleteById(long id, bool doPersist = true)
    {
        var entity = ObjectHelper.OrElseThrow(Get(id), () => new ServerException("Memory not found"));
        var files = entity.Files
            .Select(x => x.File)
            .ToList();
        Context.Set<MemoryFile>().RemoveRange(entity.Files);

        base.Delete(entity, doPersist);

        fileService.DeleteByIds(files.Select(x => x.FileStoreId).ToArray());

        Context.Set<FileContent>().RemoveRange(files);
        Context.SaveChanges();
    }

    private void CreateFiles(long id, List<FileModel> files, FileModel? narration)
    {
        var user = ObjectHelper.OrElseThrow(Utils.GetCurrentUserId(), () => new ServerException("User not found"));

        ExceptionHelper.Check(ObjectHelper.IsNotEmpty(files), "At least one file is required");

        var types = fileTypeService.GetAll();

        ExceptionHelper.Throw(files.Any(f => !types.First(x => x.Id == f.TypeId).Extensions.Select(x => x.MimeType).Contains(f.MimeType)), "Wrong file type");

        for (int i = 0; i < files.Count; i++)
        {
            var file = files[i];
            CreateFile(file, id, user, i == 0);
        }

        ObjectHelper.WhenNotNull(narration, (n) => CreateFile(n, id, user, false, true));
    }

    private void CreateFile(FileModel file, long memoryId, string userId, bool isMain = false, bool isNarration = false)
    {
        var objId = fileService.StoreFile(file);

        var content = new FileContent
        {
            TypeId = file.TypeId,
            FileStoreId = objId,
        };
        var contentId = Persistence.Create<string, FileContent>(content);

        var mapping = new MemoryFile
        {
            FileId = contentId,
            MemoryId = memoryId,
            IsNarration = isNarration,
            IsMain = isMain
        };
        Context.Set<MemoryFile>().Add(mapping);

        Persist();
    }
}
