import 'package:akf/models/responses/beneficiary_response.dart';
import '../constants/api_constants.dart';
import '../constants/app_keys.dart';
import '../services/api_services.dart';
import '../services/sharedpreferences_service.dart';

class BeneficiaryRepository {
  final _api = ApiService();

  Future<BeneficiaryResponse> getBeneficiaries() async {
    final prefs = await SharedPreferencesService.getInstance();
    final token = prefs.getString(AppKeys.token);

    final response = await _api.get(ApiConstants.getbeneficiaryUrl, token: token);
    return BeneficiaryResponse.fromJson(response.data);
  }
}
