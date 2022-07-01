using System.Drawing;

namespace Pensieve.VideoMaker.Services.Interfaces;

public interface IVideoService
{
    Task<object> VideoFromFiles(List<byte[]> images);
}
