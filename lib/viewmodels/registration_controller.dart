import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../models/requests/registration_request.dart';
import '../repositories/registration_repository.dart';
import '../roots/routes.dart';
import '../utils/snackbar_util.dart';

class RegistrationController extends GetxController {
  final RegistrationRepository _repository = RegistrationRepository();

  final isLoading = false.obs;
  final errorText = RxnString();

  Future<void> register(RegistrationRequest request) async {
    isLoading.value = true;
    errorText.value = null;

    try {
      final response = await _repository.register(request);

      if (response.statusCode == 200) {
        SnackbarUtil.showSuccess("Success", response.message ?? "Registration successful");
        Get.offAllNamed(AppRoutes.login);
      } else {
        final message = response.message ?? "Registration failed";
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
