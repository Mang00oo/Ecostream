import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

final storage = FlutterSecureStorage();

final dio = Dio();

Dio getDio() {
  return dio;
}

void configureDio() async {
  String baseUrl = await storage.read(key: "url") ?? "http://100.90.153.39:8080/";
  if (baseUrl == "none") return;
  print("Initialized dio with url: $baseUrl");
  dio.options.baseUrl = baseUrl;
  dio.options.headers = {"Authorization": "Bearer ${await storage.read(key: "token")}"};
}
void setToken(String token) async {
  await storage.write(key: "token", value: token);
  dio.options.headers = {"Authorization": "Bearer $token"};
}