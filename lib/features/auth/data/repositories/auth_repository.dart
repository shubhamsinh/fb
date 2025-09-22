import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:mis/core/api/api.dart';
import 'package:mis/core/session_variables.dart';

class AuthRepository {
  API api = API();
  Future login(String email, String password) async {
    try {
      Response response = await api.sendRequest.post(
        'api/authsignin',
        data: {'email': email, 'password': password},
      );
      var responseJson = json.decode(response.data.toString());
      print(responseJson);
      return responseJson;
    } catch (e) {
      throw e;
    }
  }

  Future resetPasseword(String password) async {
    print('Bearer ${SessionVariables.accessToken}');
    try {
      Response response = await api.sendRequest.post(
        'api/authresetpassword',
        options: Options(
          headers: {'Authorization': 'Bearer ${SessionVariables.accessToken}'},
        ),
        data: {'newPassword': password, 'confirmPassword': password},
      );
      var responseJson = json.decode(response.data.toString());
      print(responseJson);
      return responseJson;
    } catch (e) {
      throw e;
    }
  }
}
