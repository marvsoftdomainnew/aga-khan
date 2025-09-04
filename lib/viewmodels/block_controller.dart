import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../models/requests/block_request.dart';
import '../models/responses/block_reponse.dart';
import '../repositories/block_repo.dart';
import '../utils/snackbar_util.dart';

class BlockController extends GetxController {
  final BlockRepository _repository = BlockRepository();

  final isLoading = false.obs;
  final errorText = RxnString();
  final blocks = <BlockResponse>[].obs;

  Future<void> fetchBlocks(String cityName) async {
    isLoading.value = true;
    errorText.value = null;

    try {
      final request = BlockRequest(city: cityName);
      final response = await _repository.getBlocks(request);

      if (response.isNotEmpty) {
        blocks.assignAll(response);
        // SnackbarUtil.showSuccess("Success", "Blocks fetched successfully");
      } else {
        final message = "No blocks found";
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
