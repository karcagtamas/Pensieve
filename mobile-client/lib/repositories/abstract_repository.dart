import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:pensieve/configurations/app_config.dart';
import 'package:pensieve/models/model.dart';

abstract class AbstractRepository {
  final Dio dio = Dio();
  final FlutterSecureStorage storage = const FlutterSecureStorage();
  late String baseHref = "http://localhost:8080";
  late String baseApiHref = "http://localhost:8080/api";
  late String tokenKey = "token";

  AbstractRepository(AppConfig appConfig) {
    baseHref = appConfig.url;
    baseApiHref = appConfig.apiUrl;
    tokenKey = appConfig.tokenKey;
  }

  Future<T?> get<T>(String url, T Function(Map<String, dynamic>) mapper) async {
    Response response = await dio.get(
      buildUrl(url),
      options: await buildOptions(),
    );

    if (response.data == null) {
      return null;
    }

    return mapper(response.data);
  }

  Future<T?> getById<T>(
      String url, int id, T Function(Map<String, dynamic>) mapper) async {
    return get("$url/$id", mapper);
  }

  Future<List<T>> getAll<T>(
      String url, T Function(Map<String, dynamic>) mapper) async {
    Response response = await dio.get(
      url,
      options: await buildOptions(),
    );

    if (response.data == null) {
      return List.empty();
    }

    if (response.data is! List) {
      return List.empty();
    } else {
      return (response.data as List).map((e) => mapper(e)).toList();
    }
  }

  Future<void> post<T extends AbstractModel>(String url, T model) async {
    await dio.post(
      buildUrl(url),
      data: model.toJSONMap(),
      options: await buildOptions(),
    );
  }

  Future<void> put<T extends AbstractModel>(String url, T model) async {
    await dio.put(
      buildUrl(url),
      data: model.toJSONMap(),
      options: await buildOptions(),
    );
  }

  Future<void> putWithId<T extends AbstractModel>(
      String url, int id, T model) async {
    await put("$url/$id", model);
  }

  Future<void> delete(String url, int id) async {
    await dio.delete(
      buildUrl("$url/$id"),
      options: await buildOptions(),
    );
  }

  Future<Options> buildOptions() async {
    String? token = await storage.read(key: tokenKey);

    if (token != null) {
      return Options(
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token'
        },
      );
    }

    return Options(headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json'
    });
  }

  String buildUrl(String part) {
    return "$baseApiHref/$part";
  }
}
