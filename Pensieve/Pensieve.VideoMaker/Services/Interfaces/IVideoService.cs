using System.Drawing;

namespace Pensieve.VideoMaker.Services.Interfaces;

public interface IVideoService
{
    object VideoFromFiles(List<byte[]> images);
}
