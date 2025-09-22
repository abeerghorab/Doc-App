import 'dart:io';
import 'package:dio/dio.dart';

class UserService {
  static const String baseUrl =
      "https://your-api-url.com/api"; // غيرها للـ {{url}}
  static String? token; // خزنه بعد الـ login

  static Dio dio = Dio(
    BaseOptions(baseUrl: baseUrl, headers: {'Accept': 'application/json'}),
  );

  /// جلب بيانات البروفايل
  static Future<Map<String, dynamic>?> getProfile() async {
    final response = await dio.get(
      "/user/profile",
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );

    if (response.statusCode == 200) {
      return response.data;
    } else {
      throw Exception("Failed to load profile");
    }
  }

  /// تحديث بيانات البروفايل (من غير صورة)
  static Future<bool> updateProfile(Map<String, dynamic> data) async {
    final response = await dio.put(
      "/user/profile",
      data: data,
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );

    return response.statusCode == 200;
  }

  /// تحديث صورة البروفايل
  static Future<bool> updateProfileImage(File image) async {
    final formData = FormData.fromMap({
      "image": await MultipartFile.fromFile(
        image.path,
        filename: "profile.jpg",
      ),
    });

    final response = await dio.post(
      "/user/profile/image", // غيرها لو عندك endpoint مختلف
      data: formData,
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );

    return response.statusCode == 200;
  }
}
