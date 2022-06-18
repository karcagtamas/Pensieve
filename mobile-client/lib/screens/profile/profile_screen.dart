import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/components/profile/profile.dart';
import 'package:pensieve/dtos/user.dto.dart';
import 'package:pensieve/repositories/user_repository.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final userRepository = RepositoryProvider.of<UserRepository>(context);

    return Scaffold(
      body: FutureBuilder<UserDTO?>(
        future: userRepository.current(),
        builder: (ctx, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).primaryColor,
              ),
            );
          }

          if (snapshot.data == null) {
            return const Center(
              child: Text('User cannot be loaded. Try again later'),
            );
          }
          final UserDTO dto = snapshot.data as UserDTO;
          return Profile(
            user: dto,
          );
        },
      ),
    );
  }
}
