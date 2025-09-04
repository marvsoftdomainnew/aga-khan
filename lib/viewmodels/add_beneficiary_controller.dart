import 'package:akf/models/requests/add_beneficiary_request.dart';
import 'package:akf/repositorys/add_beneficiary_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../models/responses/common_response.dart';
import '../utils/snackbar_util.dart';

class AddBeneficiaryController extends GetxController {
  final AddBeneficiaryRepository _repository = AddBeneficiaryRepository();

  final isLoading = false.obs;
  final errorText = RxnString();

  Future<void> addBeneficiary(AddBeneficiaryRequest request,BuildContext context) async {
    isLoading.value = true;
    errorText.value = null;

    try {
      final CommonResponse response = await _repository.addBeneficiary(request);

      if (response.statusCode == 201 || response.statusCode == 200) {
        SnackbarUtil.showSuccess(
          "Success",
          response.message ?? "Beneficiary added successfully",
        );
        Navigator.pop(context);
      } else {
        final message = response.message ?? "Failed to add beneficiary";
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
