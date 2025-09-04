import 'package:get/get.dart';
import '../models/responses/logout_response.dart';
import '../repositories/logout_repository.dart';
import '../roots/routes.dart';
import '../services/sharedpreferences_service.dart';
import '../utils/snackbar_util.dart';

class LogoutController extends GetxController {
  final LogoutRepository _repository = LogoutRepository();

  Future<void> logoutUser() async {
    try {
      final LogoutResponse response = await _repository.logout();

      if (response.statusCode == 200) {
        // Clear stored data
        final prefs = await SharedPreferencesService.getInstance();
        await prefs.clear();

        // Navigate to login
        Get.offAllNamed(AppRoutes.login);
      } else {
        SnackbarUtil.showError(
          "Logout Failed",
          response.message ?? "Unknown error",
        );
      }
    } catch (e) {
      SnackbarUtil.showError(
        "Error",
        "Something went wrong while logging out.",
      );
    }
  }
}
