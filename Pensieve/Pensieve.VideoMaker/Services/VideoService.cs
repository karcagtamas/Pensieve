using FFMpegCore;
using FFMpegCore.Enums;
using FFMpegCore.Extend;
using FFMpegCore.Pipes;
using Pensieve.VideoMaker.Services.Interfaces;
using System.Drawing;

namespace Pensieve.VideoMaker.Services;

public class VideoService : IVideoService
{
    public async Task<object> VideoFromFiles(List<byte[]> images)
    {
        var frameSource = new RawVideoPipeSource(CreateFrames(images));
        await FFMpegArguments
            .FromPipeInput(frameSource)
            .OutputToFile("W:\\Videos\\test.mp4", true, options =>
            {
                options
                    .WithVideoCodec(VideoCodec.LibX265)
                    .WithVideoFilters(filterOptions =>
                    {
                        filterOptions.Scale(VideoSize.Hd);
                    })
                    .WithAudioCodec(AudioCodec.Aac)
                    .WithVariableBitrate(4)
                    .WithConstantRateFactor(18)
                    .WithFramerate(10)
                    .WithFastStart();
            })
            .ProcessAsynchronously();

        return "";
    }

    private IEnumerable<IVideoFrame> CreateFrames(List<byte[]> images)
    {
        for (int i = 0; i < images.Count; i++)
        {
            for (int k = 0; k < 90; k++)
            {
                var frame = GetNextFrame(images[i]);

                if (frame is not null)
                {
                    yield return frame;
                }
            }
        }
    }

    [System.Diagnostics.CodeAnalysis.SuppressMessage("Interoperability", "CA1416:Validate platform compatibility", Justification = "<Pending>")] // TODO: On linux
    private IVideoFrame? GetNextFrame(byte[] image)
    {
        var memInput = new MemoryStream(image);

        if (Image.FromStream(memInput) is Bitmap bitMap)
        {
            float width = 1024;
            float height = 768;
            var brush = new SolidBrush(Color.Black);

            float scale = Math.Min(width / bitMap.Width, height / bitMap.Height);

            var bmp = new Bitmap((int)width, (int)height);
            var graph = Graphics.FromImage(bmp);

            var scaleWidth = (int)(bitMap.Width * scale);
            var scaleHeight = (int)(bitMap.Height * scale);

            graph.FillRectangle(brush, new RectangleF(0, 0, width, height));
            graph.DrawImage(bitMap, ((int)width - scaleWidth) / 2, ((int)height - scaleHeight) / 2, scaleWidth, scaleHeight);

            return new BitmapVideoFrameWrapper(bmp);
        }

        return default;
    }
}
