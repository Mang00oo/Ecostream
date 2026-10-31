import 'package:dio/dio.dart';

import 'requests.dart';

final dio = getDio();

enum SignedInState {
  no,
  noUser,
  user
}

Future<bool> serverStatus() async {
  try {
    Response response = await dio.get('/status');
    if (response.data ?? false) {
      return true;
    } else {
      return false;
    }
  } on DioException {
    return false;
  }
}
Future<SignedInState> checkAuth() async {
  try {
    Response response = await dio.get('/auth/check');
    return switch (response.data['authState']) {
      'noProfile' => SignedInState.noUser,
      'profile' => SignedInState.user,
      _ => SignedInState.no
    };
  } on DioException {
    return SignedInState.no;
  }
}
Future<bool> masterLogin(String password) async {
  try {
    Response response = await dio.post(
      '/auth/master',
      data: {
        "password": password,
      },
    );
    if (response.data['success'] ?? false) {
      setToken(response.data['token']);
      return true;
    } else {
      return false;
    }
  } on DioException {
    return false;
  }
  
}
Future<bool> userLogin(String userID, String password) async {
  try {
    Response response = await dio.post(
      '/auth/login',
      data: {
        'user': userID,
        "password": password,
      },
    );
    if (response.data['success'] ?? false) {
      setToken(response.data['token']);
      return true;
    } else {
      return false;
    }
  } on DioException {
    return false;
  }
}
Future<bool> logout() async {
  try {
    Response response = await dio.get(
      '/auth/logout',
    );
    if (response.data['success'] ?? false) {
      setToken(response.data['token']);
      return true;
    } else {
      return false;
    }
  } on DioException {
    return false;
  }
}