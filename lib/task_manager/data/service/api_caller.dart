import 'dart:convert';

import 'package:http/http.dart';
import 'package:logger/logger.dart';
import 'package:task_manager_app_with_api/task_manager/controller/auth_controller.dart';
import 'package:task_manager_app_with_api/task_manager/data/models/api_response.dart';


class ApiCaller {

  static final Logger _logger = Logger();

  static dynamic _tryDecodeJson(String body) {
    try {
      return jsonDecode(body);
    } catch (_) {
      return null;
    }
  }

  static String _extractErrorMessage(dynamic decoded, String rawBody) {
    if (decoded is Map) {
      final data = decoded['data'] ?? decoded['message'];
      if (data != null) {
        return data.toString();
      }
    }
    return rawBody;
  }

  // getter(get) method to get data
  static Future<ApiResponse> getRequest({required String URL, Map<String, dynamic>? body}) async {

    try {
      Uri uri = Uri.parse(URL);

      _logger.i(URL);

      Response response = await get(uri, headers: {
        'token': AuthController.token ?? '',
      });

      _logger.i(response.body);

      final decoded = _tryDecodeJson(response.body);

      if (response.statusCode == 200) {
        return ApiResponse(
            responseCode: response.statusCode,
            responseData: decoded,
            isSuccess: true);
      } else {
        return ApiResponse(
            responseCode: response.statusCode,
            responseData: decoded,
            isSuccess: false,
            errorMessage: _extractErrorMessage(decoded, response.body));
      }

    } catch (e) {
      return ApiResponse(
          responseCode: -1,
          responseData: null,
          isSuccess: false,
          errorMessage: e.toString());
    }
  }

  static Future<ApiResponse> postRequest({required String URL, Map<String, dynamic>? body}) async {

    try {
      Uri uri = Uri.parse(URL);

      _logger.i(URL);

      Response response = await post(
        uri,
        headers: {
          "Accept": "application/json",
          "Content-type": "application/json",
          'token': AuthController.token ?? '',
        },
        body: body != null ? jsonEncode(body) : null,
      );

      _logger.i(response.body);

      final decoded = _tryDecodeJson(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return ApiResponse(
            responseCode: response.statusCode,
            responseData: decoded,
            isSuccess: true);
      } else {
        return ApiResponse(
            responseCode: response.statusCode,
            responseData: decoded,
            isSuccess: false,
            errorMessage: _extractErrorMessage(decoded, response.body));
      }

    } catch (e) {
      return ApiResponse(
          responseCode: -1,
          responseData: null,
          isSuccess: false,
          errorMessage: e.toString());
    }
  }
}