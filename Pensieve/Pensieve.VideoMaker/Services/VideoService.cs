using FFMpegCore;
using FFMpegCore.Enums;
using FFMpegCore.Extend;
using FFMpegCore.Pipes;
using Pensieve.VideoMaker.Services.Interfaces;
using System.Drawing;

namespace Pensieve.VideoMaker.Services;

public class VideoService : IVideoService
{
    private readonly static float videoWidth = 1024;
    private readonly static float videoHeight = 768;

    public async Task<VideoResult?> VideoFromFiles(List<byte[]> images)
    {
        if (!Directory.Exists("./temp"))
        {
            Directory.CreateDirectory("./temp");
        }
        string tempFileName = $"{DateTime.Now:yyyy-MM-dd-HH-mm-ss}-{Guid.NewGuid()}.mp4";
        string tempPath = $".\\temp\\{tempFileName}";

        var frameSource = new RawVideoPipeSource(CreateFrames(images));
        var result = await FFMpegArguments
            .FromPipeInput(frameSource)
            .OutputToFile(tempPath, true, options =>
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

        if (result)
        {
            return new VideoResult
            {
                Name = tempFileName,
                Extension = "mp4",
                Content = File.ReadAllBytes(tempPath),
                Size = new FileInfo(tempPath).Length
            };
        }

        return null;
    }

    private static IEnumerable<IVideoFrame> CreateFrames(List<byte[]> images)
    {
        var list = new List<IVideoFrame>();

        for (int i = 0; i < images.Count; i++)
        {
            var frames = GetNextFrames(images[i], 90);
            list.AddRange(frames);
        }

        return list;
    }

    [System.Diagnostics.CodeAnalysis.SuppressMessage("Interoperability", "CA1416:Validate platform compatibility", Justification = "<Pending>")]
    private static List<IVideoFrame> GetNextFrames(byte[] image, int count = 1)
    {
        var memInput = new MemoryStream(image);

        if (Image.FromStream(memInput) is Bitmap bitMap)
        {
            var brush = new SolidBrush(Color.Black);

            float scale = Math.Min(videoWidth / bitMap.Width, videoHeight / bitMap.Height);

            var bmp = new Bitmap((int)videoWidth, (int)videoHeight);
            var graph = Graphics.FromImage(bmp);

            var scaleWidth = (int)(bitMap.Width * scale);
            var scaleHeight = (int)(bitMap.Height * scale);

            graph.FillRectangle(brush, new RectangleF(0, 0, videoWidth, videoHeight));
            graph.DrawImage(bitMap, ((int)videoWidth - scaleWidth) / 2, ((int)videoHeight - scaleHeight) / 2, scaleWidth, scaleHeight);

            var list = new List<IVideoFrame>();
            for (int i = 0; i < count; i++)
            {
                list.Add(new BitmapVideoFrameWrapper(bmp));
            }

            return list;
        }

        return new List<IVideoFrame>();
    }

    public class VideoResult
    {
        public string Name { get; set; } = default!;
        public string Extension { get; set; } = default!;
        public byte[] Content { get; set; } = default!;
        public long Size { get; set; } = default;
    }
}
