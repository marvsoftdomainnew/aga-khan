import '../constants/api_constants.dart';
import '../models/requests/state_request.dart';
import '../models/responses/city_response.dart';
import '../services/api_services.dart';

class CityRepository {
  final _api = ApiService();

  Future<CityResponse> getCities(StateRequest request) async {
    final response = await _api.post(
      ApiConstants.cityUrl, // 👈 replace with your actual city endpoint
      data: request.toJson(),
    );
    return CityResponse.fromJson(response.data);
  }
}
