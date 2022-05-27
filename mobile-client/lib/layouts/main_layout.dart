import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/blocs/auth_bloc/auth_bloc.dart';
import 'package:pensieve/blocs/auth_bloc/auth_event.dart';
import 'package:pensieve/dtos/user.dto.dart';
import 'package:pensieve/repositories/user_repository.dart';

class MainLayout extends StatelessWidget {
  final Widget child;
  final UserRepository userRepository;

  const MainLayout({
    Key? key,
    required this.child,
    required this.userRepository,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Padding(
          padding: EdgeInsets.all(
            10,
          ),
          child: CircleAvatar(
            backgroundImage: NetworkImage(
                "https://th.bing.com/th/id/OIP.TrW57aw0wBRV5p4L6KyZvAHaDt?pid=ImgDet&rs=1"),
          ),
        ),
        title: Row(
          children: [
            const Text("The Tree"),
            const SizedBox(
              width: 10,
            ),
            FutureBuilder<UserDTO?>(
              future: userRepository.current(),
              builder: (ctx, snapshot) {
                if (snapshot.data != null) {
                  return Text(snapshot.data!.userName);
                }

                return const Text('');
              },
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              BlocProvider.of<AuthenticationBloc>(context).add(LoggedOut());
            },
            icon: const Icon(EvaIcons.logOutOutline),
          )
        ],
      ),
      body: child,
    );
  }
}
