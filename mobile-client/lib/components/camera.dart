import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class Camera extends StatefulWidget {
  const Camera({Key? key, required this.camera}) : super(key: key);

  final CameraDescription camera;

  @override
  State<Camera> createState() => _CameraState();
}

class _CameraState extends State<Camera> {
  late CameraController _controller;
  late Future<void> _initController;

  @override
  void initState() {
    super.initState();

    _controller = CameraController(
      widget.camera,
      ResolutionPreset.medium,
    );

    _initController = _controller.initialize();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _initController,
      builder: (ctx, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          return Column(
            children: [
              CameraPreview(_controller),
              TextButton(
                onPressed: () async {
                  try {
                    await _initController;

                    final image = await _controller.takePicture();
                    //print(image.path);

                    await Navigator.of(context).push(MaterialPageRoute(
                        builder: (ctx) => DisplayPic(imagePath: image.path)));
                  } catch (e) {
                    //print(e);
                  }
                },
                child: const Text('Take a Pic'),
              )
            ],
          );
        } else {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
      },
    );
  }
}

class DisplayPic extends StatelessWidget {
  final String imagePath;

  const DisplayPic({Key? key, required this.imagePath}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Image'),
      ),
      body: !kIsWeb
          ? Image.file(File(imagePath))
          : Image.network(
              imagePath,
            ),
    );
  }
}
