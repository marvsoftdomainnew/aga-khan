import 'package:akf/models/responses/common_response.dart';
import '../constants/api_constants.dart';
import '../constants/app_keys.dart';
import '../models/requests/add_beneficiary_request.dart';
import '../services/api_services.dart';
import '../services/sharedpreferences_service.dart';

class AddBeneficiaryRepository {
  final _api = ApiService();

  Future<CommonResponse> addBeneficiary(AddBeneficiaryRequest request) async {
    final prefs = await SharedPreferencesService.getInstance();
    final token = prefs.getString(AppKeys.token);

    final response = await _api.post(
      ApiConstants.addbeneficiaryUrl,
      data: request.toJson(), // Send full array directly
      token: token,
    );

    return CommonResponse.fromJson(response.data);
  }
}
