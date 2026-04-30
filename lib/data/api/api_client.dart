import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:ecommerce_app/data/api/api_exceptions.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/constants/app_constants.dart';

class APIClient {
  APIClient._();

  static APIClient? _apiClient;

  static APIClient getInstance() {
    _apiClient ??= APIClient._();
    return _apiClient!;
  }

  dynamic getAPI({
    required String url,
    Map<String, dynamic>? queryParams,
    bool isAuth = false,
  }) async {
    try {
      Map<String, String>? headers = {};
      if (!isAuth) {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        String token = prefs.getString(AppConstants.keyToken) ?? "";
        headers["Authorization"] = "Bearer $token";
      }
      http.Response response = await http.get(Uri.parse(url), headers: headers);
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else if (response.statusCode >= 400) {
        throw OtherException(
          title: "Server Error",
          message: "Error Code :${response.statusCode}",
        );
      }
    } on SocketException catch (e) {
      throw NetworkException(message: e.message);
    } on TimeoutException catch (e) {
      throw OtherException(
        title: "Request timed out",
        message: e.message ?? "",
      );
    } on HandshakeException catch (e) {
      throw OtherException(title: "SSL error", message: e.message);
    } on FormatException catch (e) {
      throw OtherException(title: "Invalid JSON", message: e.message);
    } catch (e) {
      throw OtherException(title: "Other", message: e.toString());
    }
  }

  dynamic postAPI({
    required String url,
    required Map<String, dynamic>? reqBody,
    bool isAuth = false,
  }) async {
    try {
      Map<String, String>? headers = {};
      if (!isAuth) {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        String token = prefs.getString(AppConstants.keyToken) ?? "";
        headers["Authorization"] = "Bearer $token";
      }
      http.Response response = await http.post(
        Uri.parse(url),
        body: reqBody != null ? jsonEncode(reqBody) : null,
        headers: headers,
      );
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else if (response.statusCode >= 400) {
        throw OtherException(
          title: "Server Error",
          message: "Error Code :${response.statusCode}",
        );
      }
    } on SocketException catch (e) {
      throw NetworkException(message: e.message);
    } on TimeoutException catch (e) {
      throw OtherException(
        title: "Request timed out",
        message: e.message ?? "",
      );
    } on HandshakeException catch (e) {
      throw OtherException(title: "SSL error", message: e.message);
    } on FormatException catch (e) {
      throw OtherException(title: "Invalid JSON", message: e.message);
    } catch (e) {
      throw OtherException(title: "Other", message: e.toString());
    }
  }
}
