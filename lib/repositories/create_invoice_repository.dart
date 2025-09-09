import 'package:akf/models/responses/create_invoice_response.dart';
import '../constants/api_constants.dart';
import '../constants/app_keys.dart';
import '../services/api_services.dart';
import '../services/sharedpreferences_service.dart';

class CreateInvoiceRepository {
  final _api = ApiService();

  Future<CreateInvoiceResponse> createInvoice() async {
    final prefs = await SharedPreferencesService.getInstance();
    final token = prefs.getString(AppKeys.token);

    final response = await _api.post(ApiConstants.createInvoiceUrl, token: token);

    // Parse and return LogoutResponse
    return CreateInvoiceResponse.fromJson(response.data);
  }
}
