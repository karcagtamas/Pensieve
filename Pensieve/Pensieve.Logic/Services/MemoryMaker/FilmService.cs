using KarcagS.Common.Tools.HttpInterceptor;
using KarcagS.Common.Tools.Services;
using KarcagS.Shared.Helpers;
using Pensieve.Logic.Services.MemoryMaker.Interfaces;
using Pensieve.VideoMaker.Services.Interfaces;

namespace Pensieve.Logic.Services.MemoryMaker;

public class FilmService : IFilmService
{
	private readonly IUtilsService<string> utils;
	private readonly IMemoryService memoryService;
	private readonly IFileService fileService;
	private readonly IVideoService videoService;

	public FilmService(IUtilsService<string> utils, IMemoryService memoryService, IFileService fileService, IVideoService videoService)
	{
		this.utils = utils;
		this.memoryService = memoryService;
		this.fileService = fileService;
		this.videoService = videoService;
	}

	public async Task ApplyFilm()
	{
		string userId = utils.GetRequiredCurrentUserId();

		List<DataAccess.Entities.MemoryMaker.Memory> memories = memoryService.GetList(x => x.OwnerId == userId && x.FilmOrder != null)
			.OrderBy(x => x.FilmOrder)
			.ToList();

		List<FileDataAccess.Entities.File> files = memories
			.SelectMany(x => x.Files)
			.Select(x => x.File)
			.Select(x => ObjectHelper.OrElseThrow(fileService.GetById(x.FileStoreId), () => new ServerException("File not found")))
			.ToList();

		await videoService.VideoFromFiles(files.Select(x => x.Content).ToList());
	}
}
