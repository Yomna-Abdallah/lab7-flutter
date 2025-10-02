import 'dart:convert';
import 'package:day3/data/api/api_client.dart';
import 'package:day3/data/models/user_models.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart' as dio;

class AuthServicies {
  final ApiClient _apiClient = ApiClient();

  Future<UserModel?> login(String username, String password) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    try {
      dio.Response loginresponse = await _apiClient.postData(
        '/auth/login',
        body: {'username': username, 'password': password},
      );

      if (loginresponse.statusCode == 200 && loginresponse.data != null) {
        final userData = UserModel.fromJson(loginresponse.data);

        prefs.setBool('isLogin', true);
        prefs.setString('userData', jsonEncode(userData.toJson()));

        return userData;
      }
    } catch (e) {
      print(e);
      return null;
    }
    return null;
  }
}
