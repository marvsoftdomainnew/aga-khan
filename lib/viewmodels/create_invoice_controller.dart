import 'package:akf/repositories/create_invoice_repository.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../models/responses/create_invoice_response.dart';
import '../utils/snackbar_util.dart';

class CreateInvoiceController extends GetxController {
  final CreateInvoiceRepository _repository = CreateInvoiceRepository();

  final isLoading = false.obs;
  final errorText = RxnString();
  final beneficiaries = <BeneficiaryList>[].obs;

  /// Fetch all
  Future<void> createInvoiceCont() async {
    isLoading.value = true;
    errorText.value = null;

    try {
      final response = await _repository.createInvoice();

      if (response.status == 200 && response.beneficiaries != null) {
        beneficiaries.assignAll(response.beneficiaries!.reversed.toList());
      } else {
        final message = response.msg ?? "Failed to load create invoice beneficiaries";
        errorText.value = message;
        SnackbarUtil.showError("Error", message);
      }
    } catch (e) {
      String message = "Unexpected error occurred";
      if (e is DioException) {
        final responseData = e.response?.data;
        if (responseData != null) {
          message = responseData['msg'] ?? e.message ?? message;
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

