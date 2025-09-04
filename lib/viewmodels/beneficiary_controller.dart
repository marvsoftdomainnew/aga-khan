import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../models/responses/beneficiary_response.dart';
import '../repositorys/beneficiary_repository.dart';
import '../utils/snackbar_util.dart';

class BeneficiaryController extends GetxController {
  final BeneficiaryRepository _repository = BeneficiaryRepository();

  final isLoading = false.obs;
  final errorText = RxnString();
  final beneficiaries = <Beneficiary>[].obs;

  /// Fetch all beneficiaries
  Future<void> fetchBeneficiaries() async {
    isLoading.value = true;
    errorText.value = null;

    try {
      final response = await _repository.getBeneficiaries();

      if (response.statusCode == 200 && response.beneficiary != null) {
        beneficiaries.assignAll(response.beneficiary!.reversed.toList());
      } else {
        final message = "Failed to load beneficiaries";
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
