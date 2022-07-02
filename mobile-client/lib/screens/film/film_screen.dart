import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pensieve/blocs/navigator_bloc/navigator_bloc.dart';
import 'package:pensieve/dtos/film/film_status.dto.dart';
import 'package:pensieve/repositories/film/film_repository.dart';
import 'package:pensieve/screens/common/viewer_screen.dart';

class FilmScreen extends StatefulWidget {
  const FilmScreen({Key? key}) : super(key: key);

  @override
  State<FilmScreen> createState() => _FilmScreenState();
}

class _FilmScreenState extends State<FilmScreen> {
  @override
  Widget build(BuildContext context) {
    final filmRepository = RepositoryProvider.of<FilmRepository>(context);

    return SingleChildScrollView(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(8),
        margin: const EdgeInsets.only(bottom: 30),
        child: FutureBuilder<FilmStatusDTO?>(
          future: filmRepository.getFilmStatus(),
          builder: (context, snapshot) {
            if (snapshot.data != null) {
              final status = snapshot.data as FilmStatusDTO;
              String? message;
              if (!status.exists) {
                message = "Film is not exists";
              } else if (!status.isActual) {
                message = "Film is not actual";
              }

              if (message != null) {
                return Container(
                  padding: const EdgeInsets.only(top: 12),
                  child: Column(
                    children: [
                      Text(
                        message,
                        style: TextStyle(
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      if (status.generateAvailable)
                        TextButton(
                          onPressed: () {
                            filmRepository.generate().then((value) {
                              setState(() {});
                            });
                          },
                          style: ButtonStyle(
                            foregroundColor: MaterialStateProperty.all(
                              Theme.of(context).primaryColor,
                            ),
                          ),
                          child: const Text('Generate'),
                        )
                    ],
                  ),
                );
              }

              return Container(
                padding: const EdgeInsets.only(top: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Film is Actual",
                      style: TextStyle(
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    ElevatedButton(
                      onPressed: () {
                        BlocProvider.of<NavigatorBloc>(context).add(
                          NavigateToViewerEvent(
                            ViewerInput(
                              type: ViewerType.Video,
                              uri: filmRepository.getVideoContentUrl(),
                            ),
                          ),
                        );
                      },
                      child: const Text('Watch'),
                    )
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
        ),
      ),
    );
  }
}
