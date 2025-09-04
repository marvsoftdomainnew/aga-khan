import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../models/requests/state_request.dart';
import '../models/responses/city_response.dart';
import '../repositories/city_repo.dart';
import '../utils/snackbar_util.dart';

class CityController extends GetxController {
  final CityRepository _repository = CityRepository();

  final isLoading = false.obs;
  final errorText = RxnString();
  final cities = <City>[].obs;

  Future<void> fetchCities(int stateId) async {
    isLoading.value = true;
    errorText.value = null;

    try {
      final request = StateRequest(state: stateId.toString());
      final response = await _repository.getCities(request);

      if (response.statusCode == 200 && response.city.isNotEmpty) {
        cities.assignAll(response.city);
        // SnackbarUtil.showSuccess("Success", "Cities fetched successfully");
      } else {
        final message = "No cities found";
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
