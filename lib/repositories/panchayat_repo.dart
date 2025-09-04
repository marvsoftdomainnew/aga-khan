import '../constants/api_constants.dart';
import '../models/requests/panchayat_request.dart';
import '../models/responses/panchayat_response.dart';
import '../services/api_services.dart';

class PanchayatRepository {
  final _api = ApiService();

  Future<List<PanchayatResponse>> getPanchayats(PanchayatRequest request) async {
    final response = await _api.post(
      ApiConstants.panchayatUrl, // 👈 apna actual endpoint yaha dalna
      data: request.toJson(),
    );

    // Response ek list hai []
    final List<dynamic> data = response.data;
    return data.map((e) => PanchayatResponse.fromJson(e)).toList();
  }
}
