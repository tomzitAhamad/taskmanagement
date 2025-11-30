import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:http/http.dart';
import 'package:task_management_prac/app.dart';
import 'package:task_management_prac/data/controller/authController.dart';
import 'package:task_management_prac/screens/sign_in.dart';

class NetworkCaller {
  static Future<NetworkResponse> getRequest(String url) async {
    try {
      Uri uri = Uri.parse(url);
      logRequest(url);
      Response response = await get(
        uri,
        headers: {'token': Authcontroller.accessToken ?? ''},
      );
      logResponse(url, response);
      final decodedBody = jsonDecode(response.body);
      if (response.statusCode == 200) {
        return NetworkResponse(
          isSuccessed: true,
          responseCode: response.statusCode,
          body: decodedBody,
        );
      } else if (response.statusCode == 401) {
        unAuthorized();
        return NetworkResponse(
          isSuccessed: false,
          responseCode: response.statusCode,
          errorMassage: 'Unauthorized',
        );
      } else {
        return NetworkResponse(
          isSuccessed: false,
          responseCode: response.statusCode,
        );
      }
    } catch (e) {
      return NetworkResponse(
        isSuccessed: false,
        responseCode: -1,
        errorMassage: e.toString(),
      );
    }
  }

  static Future<NetworkResponse> postRequest(
    String url, {
    Map<String, dynamic>? body,
  }) async {
    try {
      Uri uri = Uri.parse(url);
      logRequest(url, body: body);
      Response response = await post(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'token': Authcontroller.accessToken ?? '',
        },
        body: jsonEncode(body),
      );
      logResponse(url, response);
      final decodedBody = jsonDecode(response.body);
      if (response.statusCode == 200) {
        return NetworkResponse(
          isSuccessed: true,
          responseCode: response.statusCode,
          body: decodedBody,
        );
      } else if (response.statusCode == 401) {
        unAuthorized();
        return NetworkResponse(
          isSuccessed: false,
          responseCode: response.statusCode,
          errorMassage: 'Unauthorized',
        );
      } else {
        return NetworkResponse(
          isSuccessed: false,
          responseCode: response.statusCode,
          errorMassage: decodedBody['data'],
        );
      }
    } catch (e) {
      return NetworkResponse(
        isSuccessed: false,
        responseCode: -1,
        errorMassage: e.toString(),
      );
    }
  }

  static void unAuthorized() async {
    await Authcontroller.clearData();
    Navigator.pushNamed(TaskManagement.navContext.currentContext!, SignIn.name);
  }

  static void logRequest(String url, {Map<String, dynamic>? body}) {
    debugPrint(
      'Url:$url\n'
      'Body:$body',
    );
  }

  static void logResponse(String url, Response response) {
    debugPrint(
      'Url:$url\n'
      'Body:${response.body}\n'
      'Status code:${response.body}',
    );
  }
}

class NetworkResponse {
  final bool isSuccessed;
  final int responseCode;
  final dynamic body;
  final String? errorMassage;

  NetworkResponse({
    required this.isSuccessed,
    required this.responseCode,
    this.body,
    this.errorMassage,
  });
}
