import '../constants/api_constants.dart';
import '../models/responses/invoice_response.dart';
import '../services/api_services.dart';
import '../services/sharedpreferences_service.dart';
import '../constants/app_keys.dart';

class InvoiceRepository {
  final _api = ApiService();

  Future<InvoiceResponse> getInvoices() async {
    // Get token from SharedPreferences
    final prefs = await SharedPreferencesService.getInstance();
    final token = prefs.getString(AppKeys.token);

    // Make GET request with token
    final response = await _api.get(ApiConstants.invoiceUrl, token: token);

    // Parse and return InvoiceResponse
    return InvoiceResponse.fromJson(response.data);
  }
}
