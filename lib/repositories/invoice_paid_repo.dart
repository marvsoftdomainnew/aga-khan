import '../constants/api_constants.dart';
import '../models/requests/invoice_paid_request.dart';
import '../models/responses/invoice_paid_response.dart';
import '../services/api_services.dart';
import '../services/sharedpreferences_service.dart';
import '../constants/app_keys.dart';

class InvoicePaidRepo {
  final _api = ApiService();

  /// Fetch invoice status for a specific ID and month/year
  Future<InvoicePaidResponse> getInvoiceStatus({
    required int id,
    required InvoicePaidRequest request,
  }) async {
    // Get token from SharedPreferences
    final prefs = await SharedPreferencesService.getInstance();
    final token = prefs.getString(AppKeys.token);

    // Construct URL with ID
    final url = '${ApiConstants.invoicepaidUrl}/$id';

    final response = await _api.post(
      url,
      data: request.toJson(),
      token: token,
    );

    // Parse and return InvoiceResponse
    return InvoicePaidResponse.fromJson(response.data);
  }
   Future<InvoicePaidResponse> markInvoicePaid(String id) async {
    final prefs = await SharedPreferencesService.getInstance();
    final token = prefs.getString(AppKeys.token);
    final url = '${ApiConstants.invoicepaidUrl}/$id';

    final response = await _api.post(
      url,
      token: token,
    );

    return InvoicePaidResponse.fromJson(response.data);
  }
}
  // New method: mark invoice as paid
 