import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../models/requests/gram_request.dart';
import '../models/responses/gram_response.dart';
import '../repositories/gram_repo.dart';
import '../utils/snackbar_util.dart';

class GramController extends GetxController {
  final GramRepository _repository = GramRepository();

  final isLoading = false.obs;
  final errorText = RxnString();
  final grams = <GramResponse>[].obs;

  Future<void> fetchGrams(String panchayatName) async {
    isLoading.value = true;
    errorText.value = null;

    try {
      final request = GramRequest(panchayat: panchayatName);
      final response = await _repository.getGrams(request);

      if (response.isNotEmpty) {
        grams.assignAll(response);
        // SnackbarUtil.showSuccess("Success", "Grams fetched successfully");
      } else {
        final message = "No grams found";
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
