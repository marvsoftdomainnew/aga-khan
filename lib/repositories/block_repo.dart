import '../constants/api_constants.dart';
import '../models/requests/block_request.dart';
import '../models/responses/block_reponse.dart';
import '../services/api_services.dart';

class BlockRepository {
  final _api = ApiService();

  Future<List<BlockResponse>> getBlocks(BlockRequest request) async {
    final response = await _api.post(
      ApiConstants.blockUrl, // 👈 apna actual endpoint yaha dalna
      data: request.toJson(),
    );

    // Response ek list hai []
    final List<dynamic> data = response.data;
    return data.map((e) => BlockResponse.fromJson(e)).toList();
  }
}
