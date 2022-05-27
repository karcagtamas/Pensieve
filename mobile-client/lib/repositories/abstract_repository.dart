import 'package:dio/dio.dart';
import 'package:pensieve/configurations/app_config.dart';
import 'package:pensieve/helpers/storage.helper.dart';
import 'package:pensieve/models/model.dart';

abstract class AbstractRepository {
  final Dio dio = Dio();
  late String baseHref = "http://localhost:8080";
  late String baseApiHref = "http://localhost:8080/api";

  AbstractRepository(AppConfig appConfig) {
    baseHref = appConfig.url;
    baseApiHref = appConfig.apiUrl;
  }

  Future<R> get<R>(
    String url,
    R Function(Map<String, dynamic>) mapper,
  ) async {
    Response response = await dio.get(
      buildUrl(url),
      options: await buildOptions(),
    );

    return buildResult(response.data, mapper);
  }

  Future<R?> getById<R>(
    String url,
    int id,
    R Function(Map<String, dynamic>) mapper,
  ) async {
    return get("$url/$id", mapper);
  }

  Future<List<R>> getAll<R>(
    String url,
    R Function(Map<String, dynamic>) mapper,
  ) async {
    Response response = await dio.get(
      url,
      options: await buildOptions(),
    );

    if (response.data == null || response.data["Result"] == null) {
      return List.empty();
    }

    final result = response.data["Result"];

    if (result is! List) {
      return List.empty();
    } else {
      return (result).map((e) => mapper(e)).toList();
    }
  }

  Future<void> post<M extends AbstractModel>(
    String url,
    M model,
  ) async {
    await dio.post(
      buildUrl(url),
      data: model.toJSONMap(),
      options: await buildOptions(),
    );
  }

  Future<R> postWithResult<M extends AbstractModel, R>(
    String url,
    M model,
    R Function(Map<String, dynamic>) mapper,
  ) async {
    Response response = await dio.post(
      buildUrl(url),
      data: model.toJSONMap(),
      options: await buildOptions(),
    );

    return buildResult(response.data, mapper);
  }

  Future<void> put<M extends AbstractModel>(
    String url,
    M model,
  ) async {
    await dio.put(
      buildUrl(url),
      data: model.toJSONMap(),
      options: await buildOptions(),
    );
  }

  Future<void> putWithId<M extends AbstractModel>(
    String url,
    int id,
    M model,
  ) async {
    await put("$url/$id", model);
  }

  Future<void> delete(
    String url,
    int id,
  ) async {
    await dio.delete(
      buildUrl("$url/$id"),
      options: await buildOptions(),
    );
  }

  Future<Options> buildOptions() async {
    String? token = await StorageHelper.getAccessToken();

    return token == null
        ? Options(
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
          )
        : Options(
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
              'Authorization': 'Bearer $token',
            },
          );
  }

  String buildUrl(String part) {
    return "$baseApiHref/$part";
  }

  R buildResult<R>(
    Map<String, dynamic> data,
    R Function(Map<String, dynamic>) mapper,
  ) {
    return mapper(data["Result"]);
  }
}
