import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../models/requests/panchayat_request.dart';
import '../models/responses/panchayat_response.dart';
import '../repositories/panchayat_repo.dart';
import '../utils/snackbar_util.dart';

class PanchayatController extends GetxController {
  final PanchayatRepository _repository = PanchayatRepository();

  final isLoading = false.obs;
  final errorText = RxnString();
  final panchayats = <PanchayatResponse>[].obs;

  Future<void> fetchPanchayats(String blockName) async {
    isLoading.value = true;
    errorText.value = null;

    try {
      final request = PanchayatRequest(block: blockName);
      final response = await _repository.getPanchayats(request);

      if (response.isNotEmpty) {
        panchayats.assignAll(response);
        // SnackbarUtil.showSuccess("Success", "Panchayats fetched successfully");
      } else {
        final message = "No panchayats found";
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
