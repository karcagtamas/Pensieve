// ignore_for_file: constant_identifier_names

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pensieve/components/common/authenticated_image.dart';

class ViewerScreen extends StatefulWidget {
  static const String routeName = "/view";

  const ViewerScreen({Key? key}) : super(key: key);

  @override
  State<ViewerScreen> createState() => _ViewerScreenState();
}

class _ViewerScreenState extends State<ViewerScreen> {
  @override
  void initState() {
    SystemChrome.setPreferredOrientations([DeviceOrientation.landscapeLeft]);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final input = ModalRoute.of(context)?.settings.arguments as ViewerInput;

    return Scaffold(
      body: SafeArea(
        child: _getContent(
          input.type,
          input.uri,
        ),
      ),
    );
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    super.dispose();
  }

  Widget _getContent(ViewerType type, String url) {
    if (type == ViewerType.Image) {
      return Container(
        color: Colors.black87,
        child: Center(
          child: AuthenticatedImage(
            url: url,
          ),
        ),
      );
    } else if (type == ViewerType.Video) {
      return const Center(
        child: Text('Not implemented viewer type'),
      );
    }

    return const Center(
      child: Text('Not known viewer type'),
    );
  }
}

class ViewerInput {
  final String uri;
  final ViewerType type;

  const ViewerInput({
    required this.uri,
    required this.type,
  });
}

enum ViewerType {
  Image,
  Video,
}
