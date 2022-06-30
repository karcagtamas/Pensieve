using FFMediaToolkit.Encoding;
using FFMediaToolkit.Graphics;
using Pensieve.VideoMaker.Services.Interfaces;
using System.Drawing;
using System.Drawing.Imaging;

namespace Pensieve.VideoMaker.Services;

public class VideoService : IVideoService
{
    [System.Diagnostics.CodeAnalysis.SuppressMessage("Interoperability", "CA1416:Validate platform compatibility", Justification = "<Pending>")]
    public object VideoFromFiles(List<byte[]> images)
    {
        var file = MediaBuilder.CreateContainer("W:\\Videos\\test.mp4").WithVideo(GetSettings()).Create();

        images.ForEach(x =>
        {
            var memInput = new MemoryStream(x);

            if (Image.FromStream(memInput) is Bitmap bitMap)
            {
                var rect = new Rectangle(Point.Empty, bitMap.Size);
                var bitLock = bitMap.LockBits(rect, ImageLockMode.ReadOnly, PixelFormat.Format24bppRgb);
                var bitmapData = ImageData.FromPointer(bitLock.Scan0, ImagePixelFormat.Bgr24, bitMap.Size);
                for (int i = 0; i < 90; i++)
                {
                    file.Video.AddFrame(bitmapData);
                }
                bitMap.UnlockBits(bitLock);
            }
        });

        file.Dispose();

        return "";
    }

    private VideoEncoderSettings GetSettings()
    {
        return new VideoEncoderSettings(1280, 720, framerate: 30, codec: VideoCodec.H264)
        {
            EncoderPreset = EncoderPreset.Fast,
            CRF = 18,
        };
    }
}
