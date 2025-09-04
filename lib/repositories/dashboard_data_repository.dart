import 'package:akf/models/responses/dashboard_data_response.dart';
import '../constants/api_constants.dart';
import '../constants/app_keys.dart';
import '../services/api_services.dart';
import '../services/sharedpreferences_service.dart';

class DashboardDataRepository {
  final _api = ApiService();

  Future<DashboardDataResponse> getDashboardData() async {
    final prefs = await SharedPreferencesService.getInstance();
    final token = prefs.getString(AppKeys.token);

    final response = await _api.post(ApiConstants.dashboardDataUrl, token: token);

    return DashboardDataResponse.fromJson(response.data);
  }
}
