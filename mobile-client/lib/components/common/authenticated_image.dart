import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/helpers/storage.helper.dart';
import 'package:pensieve/repositories/user_repository.dart';

class AuthenticatedImage extends StatelessWidget {
  final String url;
  final double? height;
  final double? width;

  const AuthenticatedImage({
    Key? key,
    required this.url,
    this.height,
    this.width,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final userRepository = RepositoryProvider.of<UserRepository>(context);

    return FutureBuilder<String?>(
      future: StorageHelper.getAccessToken(),
      builder: (context, snapshot) {
        if (snapshot.data == null) {
          return Center(
            child: CircularProgressIndicator(
              color: Theme.of(context).primaryColor,
            ),
          );
        }

        return Image.network(
          url,
          fit: BoxFit.cover,
          height: height,
          width: width,
          headers: userRepository.getHeaders(
            snapshot.data,
          ),
          loadingBuilder: (ctx, child, loading) {
            if (loading == null) {
              return child;
            }

            return SizedBox(
              width: width,
              height: height,
              child: Center(
                child: CircularProgressIndicator(
                  color: Theme.of(ctx).primaryColor,
                ),
              ),
            );
          },
        );
      },
    );
  }
}
