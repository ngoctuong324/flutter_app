import 'package:dio/dio.dart';
import '../model/user_login.dart';

class AuthAPI {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: "https://dummyjson.com",
      headers: {"Content-Type": "application/json"},
    ),
  );

  UserLogin? _currentUser;

  Future<bool> login(String username, String password) async {
    try {
      final res = await _dio.post(
        "/auth/login",
        data: {"username": username, "password": password, "expiresInMins": 60},
      );

      _currentUser = UserLogin.fromJson(
        res.data,
        res.data["accessToken"] ?? "",
      );

      return true;
    } catch (e) {
      print("Login error: $e");
      return false;
    }
  }

  UserLogin? getUser() => _currentUser;
}
