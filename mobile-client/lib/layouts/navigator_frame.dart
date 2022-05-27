import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/blocs/navigator_bloc/navigator_bloc.dart';

class NavigatorFrame extends StatefulWidget {
  final Widget child;

  const NavigatorFrame({Key? key, required this.child}) : super(key: key);

  @override
  State<NavigatorFrame> createState() => _NavigatorFrameState();
}

class _NavigatorFrameState extends State<NavigatorFrame> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigatorBloc, dynamic>(
      builder: (context, state) => widget.child,
    );
  }
}
