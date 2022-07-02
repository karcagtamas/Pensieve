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

  @override
  void initState() {
    super.initState();
    final userRepository = RepositoryProvider.of<UserRepository>(context);
    _controller = VideoPlayerController.network(
      widget.url,
      httpHeaders: userRepository.getHeaders(widget.token),
    );

    _initializeVideoPlayerFuture = _controller.initialize();

    _controller.play();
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
                if (_controller.value.isPlaying) {
                  _controller.pause();
                } else {
                  _controller.play();
                }
              });
            },
            child: AspectRatio(
              aspectRatio: _controller.value.aspectRatio,
              child: VideoPlayer(_controller),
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
    _controller.dispose();
    super.dispose();
  }
}
