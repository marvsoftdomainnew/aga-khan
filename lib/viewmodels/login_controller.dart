import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../constants/app_keys.dart';
import '../models/requests/login_request.dart';
import '../repositories/login_repository.dart';
import '../roots/routes.dart';
import '../services/sharedpreferences_service.dart';
import '../utils/snackbar_util.dart';

class LoginController extends GetxController {
  final LoginRepository _repository = LoginRepository();

  final isLoading = false.obs;
  final errorText = RxnString();

  Future<void> login(String mobile, String password) async {
    isLoading.value = true;
    errorText.value = null;

    try {
      final request = LoginRequest(mobile: mobile, password: password);
      final response = await _repository.login(request);

      if (response.statusCode == 200 && response.token != null) {
        final token =response.token!;
        final prefs = await SharedPreferencesService.getInstance();
        await prefs.setString(AppKeys.token, token);
        await prefs.setBool(AppKeys.isLogin, true);

        // Print user data before saving
        if (response.user != null) {
          final userJson = jsonEncode(response.user!.toJson());
          debugPrint("🔍 User data to be saved: $userJson"); // <-- PRINT HERE
          await prefs.setString(AppKeys.user, userJson);
        }
        // // save only user data separately
        // if (response.user != null) {
        //   await prefs.setString(AppKeys.user, jsonEncode(response.user!.toJson()));
        // }
        SnackbarUtil.showSuccess("Success", response.message ?? "Login successful");
        Get.offAllNamed(AppRoutes.dashboard);
      } else {
        final message = response.message ?? "Login failed";
        errorText.value = message;
        SnackbarUtil.showError("Error", message);
      }
    } catch (e) {
      String message = "Unexpected error occurred";
      if (e is DioException) {
        final responseData = e.response?.data;
        if (responseData != null) {
          message = responseData['message'] ?? e.message ?? message;
        } else {
          message = e.message ?? message;
        }
      } else {
        message = "Unexpected error: $e";
      }
      errorText.value = message;
      SnackbarUtil.showError("Error", message);
    } finally {
      isLoading.value = false;
    }
  }
}

