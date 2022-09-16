using AutoMapper;
using KarcagS.Common.Tools.HttpInterceptor;
using KarcagS.Common.Tools.Repository;
using KarcagS.Common.Tools.Services;
using KarcagS.Shared.Helpers;
using MimeMapping;
using Pensieve.DataAccess;
using Pensieve.DataAccess.Entities;
using Pensieve.DataAccess.Entities.Film;
using Pensieve.DataAccess.Enums;
using Pensieve.Logic.DTOs.Film;
using Pensieve.Logic.Models.MemoryMaker;
using Pensieve.Logic.Services.Film.Interfaces;
using Pensieve.Logic.Services.Interfaces;
using Pensieve.Logic.Services.MemoryMaker.Interfaces;
using Pensieve.VideoMaker.Services.Interfaces;
using static Pensieve.VideoMaker.Services.VideoService;

namespace Pensieve.Logic.Services.Film;

public class FilmService : MapperRepository<UserFilm, long, string>, IFilmService
{
    private readonly IMemoryService memoryService;
    private readonly IFileService fileService;
    private readonly IVideoService videoService;
    private readonly IUserService userService;

    public FilmService(DatabaseContext dbContext, ILoggerService loggerService, IUtilsService<string> utils, IMapper mapper, IMemoryService memoryService, IFileService fileService, IVideoService videoService, IUserService userService) : base(dbContext, loggerService, utils, mapper, "Film")
    {
        this.memoryService = memoryService;
        this.fileService = fileService;
        this.videoService = videoService;
        this.userService = userService;
    }

    public async Task ApplyFilm()
    {
        User user = ObjectHelper.OrElseThrow(Utils.GetCurrentUser<User>(), () => new ServerException("User not found"));

        if (user.HasActualFilm)
        {
            return;
        }

        List<DataAccess.Entities.Memories.Memory> memories = memoryService.GetList(x => x.CreatorId == user.Id && x.FilmOrder != null)
            .OrderBy(x => x.FilmOrder)
            .ToList();

        List<FileDataAccess.Entities.File> files = memories
            .SelectMany(x => x.Files)
            .Select(x => x.File)
            .Select(x => ObjectHelper.OrElseThrow(fileService.GetById(x.FileStoreId), () => new ServerException("File not found")))
            .ToList();

        VideoResult result = ObjectHelper.OrElseThrow(await videoService.VideoFromFiles(files.Select(x => x.Content).ToList()), () => new ServerException("Error during the film rendering process"));

        // Store new video
        string fileStoreId = fileService.StoreFile(new FileModel
        {
            Name = result.Name,
            Content = result.Content,
            Extension = result.Extension,
            MimeType = MimeUtility.GetMimeMapping(result.Name),
            Size = result.Size,
            TypeId = (int)FileTypeId.Video
        });

        var prevFilm = GetList(x => x.UserId == user.Id).FirstOrDefault();

        // Clear prev
        if (ObjectHelper.IsNotNull(prevFilm))
        {
            fileService.DeleteByIds(new[] { prevFilm.FileStoreId });
            Delete(prevFilm);
        }

        // Add new entity
        Create(new UserFilm
        {
            FileStoreId = fileStoreId
        });

        user.HasActualFilm = true;
        userService.Update(user);
    }

    public bool Exists()
    {
        User user = ObjectHelper.OrElseThrow(Utils.GetCurrentUser<User>(), () => new ServerException("User not found"));
        var film = GetList(x => x.UserId == user.Id).FirstOrDefault();

        return ObjectHelper.IsNotNull(film);
    }

    public FilmDTO GetFilm(string id)
    {
        UserFilm film = ObjectHelper.OrElseThrow(GetList(x => x.FileStoreId == id).FirstOrDefault(), () => new ServerException("Film not found"));

        var header = Mapper.Map<FilmHeaderDTO>(film);

        var file = ObjectHelper.OrElseThrow(fileService.GetById(id), () => new ServerException("Video not found"));

        return new FilmDTO(file, header);
    }

    public FilmStatusDTO GetFilmStatus()
    {
        User user = ObjectHelper.OrElseThrow(Utils.GetCurrentUser<User>(), () => new ServerException("User not found"));
        var hasFilmMemory = memoryService.GetList(x => x.CreatorId == user.Id && x.FilmOrder != null).Any();

        var exists = Exists();

        return new FilmStatusDTO
        {
            Exists = exists,
            IsActual = user.HasActualFilm,
            GenerateAvailable = hasFilmMemory && !user.HasActualFilm,
            NeedGenerate = !exists || !user.HasActualFilm
        };
    }

    public FilmDTO GetUserFilm()
    {
        User user = ObjectHelper.OrElseThrow(Utils.GetCurrentUser<User>(), () => new ServerException("User not found"));
        UserFilm film = ObjectHelper.OrElseThrow(GetList(x => x.UserId == user.Id).FirstOrDefault(), () => new ServerException("Film not found"));

        var header = Mapper.Map<FilmHeaderDTO>(film);

        var file = ObjectHelper.OrElseThrow(fileService.GetById(film.FileStoreId), () => new ServerException("Video not found"));

        return new FilmDTO(file, header);
    }
}
