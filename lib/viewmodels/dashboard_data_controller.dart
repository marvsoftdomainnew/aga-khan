import 'package:akf/models/responses/dashboard_data_response.dart';
import 'package:akf/repositorys/dashboard_data_repository.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../utils/snackbar_util.dart';

class DashboardDataController extends GetxController {
  final DashboardDataRepository _repository = DashboardDataRepository();

  final isLoading = false.obs;
  final errorText = RxnString();
  final dashboardData = Rxn<DashboardDataResponse>();

  /// Fetch Dashboard Data
  Future<void> fetchDashboardData() async {
    isLoading.value = true;
    errorText.value = null;

    try {
      final response = await _repository.getDashboardData();

      if (response.statusCode == 200) {
        dashboardData.value = response;
      } else {
        final message = "Failed to load dashboard data";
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
