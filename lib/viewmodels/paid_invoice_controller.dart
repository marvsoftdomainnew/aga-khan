import 'package:get/get.dart';
import '../models/requests/invoice_paid_request.dart';
import '../models/responses/invoice_paid_response.dart';
import '../repositories/invoice_paid_repo.dart';

class PaidInvoiceController extends GetxController {
  final InvoicePaidRepo _repo = InvoicePaidRepo();

  var isLoading = false.obs;
  var invoiceResponse = Rxn<InvoicePaidResponse>();
  var errorMessage = ''.obs;
  
  get invoices => null;

  // Fetch invoice status
  Future<void> fetchInvoiceStatus({
    required int id,
    required String month,
    required String year,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final request = InvoicePaidRequest(month: month, year: year);
      final response = await _repo.getInvoiceStatus(id: id, request: request);
      invoiceResponse.value = response;
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> markAsPaid(String id) async {
  try {
    isLoading.value = true;
    errorMessage.value = '';

    final response = await _repo.markInvoicePaid(id);

    final index = invoices.indexWhere((i) => i.id.toString() == id);
    if (index != -1) {
      invoices[index].status = "paid"; 
      invoices.refresh(); 
    }

    invoiceResponse.value = response;

  } catch (e) {
    errorMessage.value = e.toString();
  } finally {
    isLoading.value = false;
  }
}

}
