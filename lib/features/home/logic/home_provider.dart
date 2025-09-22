/*import 'dart:developer';

import 'package:docapp/core/app_data.dart';
import 'package:docapp/core/local_storage/shared_prefereneces_helper.dart';
import 'package:docapp/core/networking/api_constants.dart';
import 'package:docapp/core/networking/dio_factory.dart';
import 'package:docapp/features/home/models/doctors_response_model.dart';
import 'package:docapp/features/home/models/profile_response_model.dart';
import 'package:docapp/features/home/models/specializations_response_model.dart';
import 'package:flutter/material.dart';

class HomeProvider extends ChangeNotifier {
  List<SpecializationModel> specializations = [];

  void getAllSpecializations() async {
    final token = SharedPreferenecesHelper.getString('token')!;
    try {
      final response = await DioFactory.getData(
        ApiConstants.specializations,
        token: token,
      );
      final data = SpecializationsResponseModel.fromJson(response.data);
      if (data.status) {
        specializations = data.specializations;
        notifyListeners();
      }
    } catch (_) {}
  }

  List<DoctorModel> doctors = [];
  void getAllDoctors() async {
    final token = SharedPreferenecesHelper.getString('token')!;
    try {
      final response = await DioFactory.getData(
        ApiConstants.doctors,
        token: token,
      );
      final data = DoctorsResponseModel.fromJson(response.data);
      if (data.status) {
        doctors = data.doctors;
        notifyListeners();
      }
    } catch (_) {}
  }

  void getUserProfile() async {
    try {
      final token = SharedPreferenecesHelper.getString('token')!;
      final response = await DioFactory.getData(
        ApiConstants.profile,
        token: token,
      );
      final data = ProfileResponseModel.fromJson(response.data);
      if (data.status) {
        user = data.user;
      }
    } catch (e) {}
  }
}*/
import 'dart:developer';
import 'package:docapp/core/app_data.dart';
import 'package:docapp/core/local_storage/shared_prefereneces_helper.dart';
import 'package:docapp/core/networking/api_constants.dart';
import 'package:docapp/core/networking/dio_factory.dart';
import 'package:docapp/features/home/models/doctors_response_model.dart';
import 'package:docapp/features/home/models/profile_response_model.dart';
import 'package:docapp/features/home/models/specializations_response_model.dart';
import 'package:flutter/material.dart';

class HomeProvider extends ChangeNotifier {
  bool isLoading = false; // ✅ عشان نستخدمه في UI
  List<SpecializationModel> specializations = [];
  List<DoctorModel> doctors = [];

  /// Get All Specializations
  Future<void> getAllSpecializations() async {
    isLoading = true;
    notifyListeners();

    final token = SharedPreferenecesHelper.getString('token')!;
    try {
      final response = await DioFactory.getData(
        ApiConstants.specializations,
        token: token,
      );
      log("Specializations response: ${response.data}");

      final data = SpecializationsResponseModel.fromJson(response.data);
      if (data.status) {
        specializations = data.specializations;
      } else {
        specializations = [];
      }
    } catch (e) {
      log("Error fetching specializations: $e");
      specializations = [];
    }

    isLoading = false;
    notifyListeners();
  }

  /// Get All Doctors
  void getAllDoctors() async {
    final token = SharedPreferenecesHelper.getString('token')!;
    try {
      isLoading = true;
      notifyListeners();

      final response = await DioFactory.getData(
        ApiConstants.doctors,
        token: token,
      );
      final data = DoctorsResponseModel.fromJson(response.data);
      if (data.status) {
        doctors = data.doctors;
      }
    } catch (e, s) {
      log("❌ Error in getAllDoctors: $e");
      log(s.toString());
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  /// Get User Profile
  void getUserProfile() async {
    try {
      isLoading = true;
      notifyListeners();

      final token = SharedPreferenecesHelper.getString('token')!;
      final response = await DioFactory.getData(
        ApiConstants.profile,
        token: token,
      );
      final data = ProfileResponseModel.fromJson(response.data);
      if (data.status) {
        user = data.user;
      }
    } catch (e, s) {
      log("❌ Error in getUserProfile: $e");
      log(s.toString());
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
