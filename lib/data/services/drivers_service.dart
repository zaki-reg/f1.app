import 'package:dio/dio.dart';
import 'package:f1_app/constants/strings.dart';
import 'package:flutter/material.dart';

class DriversService {
  late Dio dio;

  DriversService() {
    BaseOptions options = BaseOptions(
      baseUrl: baseUrl,
      receiveDataWhenStatusError: true,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
    );

    dio = Dio(options);
  }

  Future<List<dynamic>> getAllDrivers() async {
    try {
      // dio.get automatically joins baseUrl and path
      Response response = await dio.get(getDriversUrl);

      // Note: OpenF1 returns a List directly, not a map with a 'data' key
      return response.data as List<dynamic>;
    } catch (e) {
      debugPrint("API Error: ${e.toString()}");
      return [];
    }
  }
}
