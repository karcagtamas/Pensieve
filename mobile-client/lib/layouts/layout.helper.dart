import 'package:badges/badges.dart';
import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/blocs/auth/auth_bloc/auth_bloc.dart';
import 'package:pensieve/blocs/navigator_bloc/navigator_bloc.dart';

class LayoutHelper {
  static PreferredSizeWidget buildAppBar(
    BuildContext ctx, {
    void Function()? onIconTap,
    bool enablePop = false,
  }) {
    return AppBar(
      leading: enablePop
          ? IconButton(
              onPressed: () {
                BlocProvider.of<NavigatorBloc>(ctx).add(NavigatorPop());
              },
              icon: const Icon(
                Icons.arrow_back,
              ),
              color: Theme.of(ctx).primaryColor,
            )
          : GestureDetector(
              onTap: onIconTap,
              child: Padding(
                padding: const EdgeInsets.all(6.0),
                child: Badge(
                  badgeContent: const Text(
                    '1',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  badgeColor: Colors.orange,
                  child: Image.asset("assets/logo.png"),
                ),
              ),
            ),
      title: Row(
        children: [
          Text(
            'Pensieve',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Theme.of(ctx).primaryColor,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          onPressed: () {
            BlocProvider.of<AuthenticationBloc>(ctx).add(LoggedOut());
          },
          icon: const Icon(EvaIcons.logOutOutline),
          color: Theme.of(ctx).primaryColor,
        )
      ],
    );
  }
}
