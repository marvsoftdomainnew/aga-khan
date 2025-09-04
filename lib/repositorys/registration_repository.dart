import '../models/requests/registration_request.dart';
import '../models/responses/common_response.dart';
import '../constants/api_constants.dart';
import '../services/api_services.dart';

class RegistrationRepository {
  final _api = ApiService();

  Future<CommonResponse> register(RegistrationRequest request) async {
    final response = await _api.post(
      ApiConstants.signupUrl,
      data: request.toJson(),
    );
    return CommonResponse.fromJson(response.data);
  }
}
