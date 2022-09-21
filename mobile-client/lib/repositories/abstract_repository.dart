// ignore_for_file: constant_identifier_names

import 'package:dio/dio.dart';
import 'package:pensieve/configurations/app_config.dart';
import 'package:pensieve/dtos/auth/token.dto.dart';
import 'package:pensieve/dtos/boolean.dto.dart';
import 'package:pensieve/helpers/storage.helper.dart';
import 'package:pensieve/models/model.dart';

enum HttpMethod {
  Get("GET"),
  Post("POST"),
  Put("PUT"),
  Delete("DELETE");

  final String key;

  const HttpMethod(this.key);
}

class HttpRequest<M extends AbstractModel, R> {
  final String url;
  final HttpMethod method;
  final M? model;
  final Map<String, dynamic>? queryParams;
  final R Function(Map<String, dynamic>)? mapper;

  HttpRequest({
    required this.url,
    required this.method,
    this.model,
    this.mapper,
    this.queryParams,
  });
}

class HttpResult<R> {
  final R? result;
  late final List<R> results;

  HttpResult(this.result) {
    if (result != null) {
      results = [result as R];
    } else {
      results = List.empty();
    }
  }

  HttpResult.empty()
      : result = null,
        results = List.empty();

  HttpResult.list(this.results) : result = null;
}

class RepositorySettings {
  final AppConfig config;
  final void Function() redirect;

  RepositorySettings(this.config, this.redirect);
}

abstract class AbstractRepository {
  final RepositorySettings settings;
  final Dio dio = Dio();
  late String baseHref = "http://localhost:8080";
  late String baseApiHref = "http://localhost:8080/api";

  AbstractRepository(
    this.settings,
  ) {
    baseHref = settings.config.url;
    baseApiHref = settings.config.apiUrl;
  }

  Future<R> get<R>(
    String url,
    R Function(Map<String, dynamic>) mapper,
  ) async {
    return (await sendRequest(
      HttpRequest(
        url: url,
        method: HttpMethod.Get,
        mapper: mapper,
      ),
    ))
        .result as R;
  }

  Future<R?> getById<R>(
    String url,
    int id,
    R Function(Map<String, dynamic>) mapper,
  ) =>
      get("$url/$id", mapper);

  Future<BooleanDTO> getBoolean(String url) => get(url, BooleanDTO.fromJSON);

  Future<List<R>> getList<R>(
    String url,
    R Function(Map<String, dynamic>) mapper, {
    Map<String, dynamic>? queryParams,
  }) async {
    return (await sendRequest(
      HttpRequest(
        url: url,
        method: HttpMethod.Get,
        mapper: mapper,
        queryParams: queryParams,
      ),
    ))
        .results;
  }

  Future<void> postWithoutBody(
    String url,
  ) async {
    await sendRequest(
      HttpRequest(
        url: url,
        method: HttpMethod.Post,
      ),
    );
  }

  Future<void> post<M extends AbstractModel>(
    String url,
    M model,
  ) async {
    await sendRequest(
      HttpRequest(
        url: url,
        method: HttpMethod.Post,
        model: model,
      ),
    );
  }

  Future<R> postWithResult<M extends AbstractModel, R>(
    String url,
    M model,
    R Function(Map<String, dynamic>) mapper,
  ) async {
    return (await sendRequest(
      HttpRequest(
        url: url,
        method: HttpMethod.Post,
        model: model,
        mapper: mapper,
      ),
    ))
        .result as R;
  }

  Future<void> put<M extends AbstractModel>(
    String url,
    M model,
  ) async {
    await sendRequest(
      HttpRequest(
        url: url,
        method: HttpMethod.Put,
        model: model,
      ),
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
    await sendRequest(
      HttpRequest(
        url: "$url/$id",
        method: HttpMethod.Delete,
      ),
    );
  }

  Future<HttpResult<R>> sendRequest<M extends AbstractModel, R>(
    HttpRequest<M, R> request,
  ) async {
    Response response;
    try {
      response = await dio.fetch(await buildOptions(
        request.url,
        request.method,
        request.model == null ? null : request.model!.toJSONMap(),
        request.queryParams,
      ));
    } catch (error) {
      if (error is DioError) {
        if (error.response?.statusCode == 401) {
          // Do refresh
          if (await StorageHelper.getRefreshToken() != null) {
            final res = await _doTokenRefresh();
            if (res) {
              // Try again
              return sendRequest(request);
            } else {
              // redirect to login
              settings.redirect();
            }
          } else {
            // redirect to login
            settings.redirect();
          }
        }
      }

      return HttpResult.empty();
    }

    if (request.mapper == null) {
      return HttpResult.empty();
    }

    if (response.data == null) {
      return HttpResult.empty();
    }

    if (response.data["Result"] is List) {
      return HttpResult.list(buildResultList(response.data, request.mapper!));
    }

    return HttpResult(buildResult(response.data, request.mapper!));
  }

  Future<RequestOptions> buildOptions(
    String url,
    HttpMethod method,
    dynamic data,
    Map<String, dynamic>? queryParams,
  ) async {
    String? token = await StorageHelper.getAccessToken();

    return RequestOptions(
      path: buildUrl(url),
      data: data,
      method: method.key,
      headers: getHeaders(token),
      queryParameters: queryParams,
    );
  }

  Map<String, String> getHeaders(String? token) {
    return token == null || token.trim() == ''
        ? {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          }
        : {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
            'Authorization': 'Bearer $token',
          };
  }

  String buildUrl(String part) {
    return "$baseApiHref/$part";
  }

  R buildResult<R>(
    Map<String, dynamic> data,
    R Function(Map<String, dynamic>) mapper,
  ) {
    final result = data["Result"];
    return mapper(result);
  }

  List<R> buildResultList<R>(
    Map<String, dynamic> data,
    R Function(Map<String, dynamic>) mapper,
  ) {
    final result = data["Result"];

    if (result == null) {
      return List.empty();
    }

    if (result is! List) {
      return List.empty();
    }

    return result.map((e) => mapper(e)).toList();
  }

  Future<bool> _doTokenRefresh() async {
    try {
      final response = await dio.fetch(
        RequestOptions(
          path: buildUrl('Auth/Refresh'),
          method: "GET",
          headers: getHeaders(null),
          queryParameters: {
            "clientId": await StorageHelper.getClientId(),
            "refreshToken": await StorageHelper.getRefreshToken(),
          },
        ),
      );

      if (response.data == null) {
        return false;
      }

      final dto = TokenDTO.fromJSON(response.data["Result"]);

      await StorageHelper.setAccessToken(dto.accessToken);
      await StorageHelper.setRefreshToken(dto.refreshToken);
      await StorageHelper.setUserId(dto.userId);
      await StorageHelper.setClientId(dto.clientId);

      return true;
    } catch (error) {
      await _clearToken();
      return false;
    }
  }

  Future<void> _clearToken() async {
    await StorageHelper.removeAccessToken();
    await StorageHelper.removeRefreshToken();
    await StorageHelper.removeUserId();
    await StorageHelper.removeClientId();
  }
}
