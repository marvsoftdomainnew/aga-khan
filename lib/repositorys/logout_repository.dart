import '../constants/api_constants.dart';
import '../constants/app_keys.dart';
import '../models/responses/logout_response.dart';
import '../services/api_services.dart';
import '../services/sharedpreferences_service.dart';

class LogoutRepository {
  final _api = ApiService();

  Future<LogoutResponse> logout() async {
    final prefs = await SharedPreferencesService.getInstance();
    final token = prefs.getString(AppKeys.token);

    final response = await _api.post(ApiConstants.logoutUrl, token: token);

    // Parse and return LogoutResponse
    return LogoutResponse.fromJson(response.data);
  }
}
