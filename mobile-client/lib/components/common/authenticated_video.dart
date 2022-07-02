import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:pensieve/components/common/video.dart';
import 'package:pensieve/helpers/storage.helper.dart';

class AuthenticatedVideo extends StatelessWidget {
  final String url;
  final double? height;
  final double? width;

  const AuthenticatedVideo({
    Key? key,
    required this.url,
    this.height,
    this.width,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String?>(
      future: StorageHelper.getAccessToken(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          if (snapshot.data != null) {
            return Video(
              url: url,
              token: snapshot.data!,
            );
          }

          return const Center(
            child: Text('Video cannot be loaded'),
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
}
