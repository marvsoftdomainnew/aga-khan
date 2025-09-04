import '../constants/api_constants.dart';
import '../models/requests/gram_request.dart';
import '../models/responses/gram_response.dart';
import '../services/api_services.dart';

class GramRepository {
  final _api = ApiService();

  Future<List<GramResponse>> getGrams(GramRequest request) async {
    final response = await _api.post(
      ApiConstants.gramUrl, // 👈 yaha apna actual endpoint dalna
      data: request.toJson(),
    );

    // Response ek list hai []
    final List<dynamic> data = response.data;
    return data.map((e) => GramResponse.fromJson(e)).toList();
  }
}
