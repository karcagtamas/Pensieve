import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/repositories/user_repository.dart';
import 'package:video_player/video_player.dart';

class Video extends StatefulWidget {
  final String url;
  final String token;
  final double? height;
  final double? width;

  const Video({
    Key? key,
    required this.url,
    required this.token,
    this.height,
    this.width,
  }) : super(key: key);

  @override
  State<Video> createState() => _VideoState();
}

class _VideoState extends State<Video> {
  late VideoPlayerController _controller;
  late Future<void> _initializeVideoPlayerFuture;

  bool muted = false;
  bool isPlaying = false;

  bool showToolbar = true;

  Duration? duration;
  Duration? current;
  double sliderValue = 0;

  int refreshTime = 0;

  @override
  void initState() {
    super.initState();
    final userRepository = RepositoryProvider.of<UserRepository>(context);
    _controller = VideoPlayerController.network(
      widget.url,
      httpHeaders: userRepository.getHeaders(widget.token),
    );

    _initializeVideoPlayerFuture = _controller.initialize();

    _controller.addListener(_controllerListener);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _initializeVideoPlayerFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          return GestureDetector(
            onTap: () {
              setState(() {
                showToolbar = !showToolbar;
              });
            },
            child: Stack(
              alignment: AlignmentDirectional.bottomCenter,
              children: [
                AspectRatio(
                  aspectRatio: _controller.value.aspectRatio,
                  child: VideoPlayer(_controller),
                ),
                if (showToolbar)
                  Container(
                    height: 88,
                    margin: const EdgeInsets.only(
                      bottom: 8,
                      right: 8,
                      left: 8,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.only(top: 4),
                          child: Slider(
                            value: sliderValue,
                            onChanged: (v) {
                              final secs =
                                  ((duration?.inSeconds ?? 0) * v).toInt();

                              _controller
                                  .seekTo(Duration(seconds: secs))
                                  .then((value) => _updateToolbar());
                            },
                            thumbColor: Colors.white70,
                            activeColor: Colors.white60,
                            inactiveColor: Colors.white30,
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // left
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      _controller.setVolume(muted ? 1.0 : 0.0);

                                      setState(() {
                                        muted = !muted;
                                      });
                                    },
                                    icon: Icon(
                                      muted
                                          ? Icons.volume_mute
                                          : Icons.volume_up,
                                      color: Colors.white70,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // center
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      if (isPlaying) {
                                        _controller.pause();
                                      } else {
                                        _controller.play();
                                      }

                                      setState(() {
                                        isPlaying = !isPlaying;
                                      });
                                    },
                                    icon: Icon(
                                      isPlaying
                                          ? Icons.pause
                                          : Icons.play_arrow,
                                      color: Colors.white70,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // right
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Container(
                                    margin: const EdgeInsets.only(right: 16),
                                    child: Text(
                                      '${_getTextFromDuration(current)} / ${_getTextFromDuration(duration)}',
                                      style: const TextStyle(
                                        color: Colors.white70,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          );
        }

        return Center(
          child: CircularProgressIndicator(
            color: Theme.of(context).primaryColor,
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.removeListener(_controllerListener);
    _controller.dispose();
    super.dispose();
  }

  void _controllerListener() {
    final now = DateTime.now().millisecondsSinceEpoch;

    if (now < refreshTime) {
      return;
    }

    refreshTime = now + 200;

    _updateToolbar();
  }

  void _updateToolbar() {
    duration ??= _controller.value.duration;

    final max = duration?.inSeconds ?? 1;
    final curr = _controller.value.position.inSeconds;

    setState(() {
      current = _controller.value.position;
      sliderValue = curr / max;
    });
  }

  String _getTextFromDuration(Duration? duration) {
    if (duration == null) {
      return "00:00";
    }

    final allSec = duration.inSeconds;
    final mins = allSec ~/ 60;
    final secs = allSec - mins * 60;

    return "${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}";
  }
}
