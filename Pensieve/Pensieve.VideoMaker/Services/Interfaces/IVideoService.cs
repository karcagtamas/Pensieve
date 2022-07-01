using static Pensieve.VideoMaker.Services.VideoService;

namespace Pensieve.VideoMaker.Services.Interfaces;

public interface IVideoService
{
    Task<VideoResult?> VideoFromFiles(List<byte[]> images);
}
