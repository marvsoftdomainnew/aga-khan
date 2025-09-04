import 'package:akf/models/responses/invoice_response.dart';
import 'package:get/get.dart';
import '../models/requests/invoice_paid_request.dart';
import '../models/responses/invoice_paid_response.dart';
import '../repositories/invoice_paid_repo.dart';

class PaidInvoiceController extends GetxController {
  final InvoicePaidRepo _repo = InvoicePaidRepo();

  var isLoadingMap = <String, bool>{}.obs;
  var invoices = <Invoice>[].obs; // reactive list

  var invoiceResponse = Rxn<InvoicePaidResponse>();
  var errorMessage = ''.obs;

  // Fetch invoice status
  Future<void> fetchInvoiceStatus({
    required int id,
    required String month,
    required String year,
  }) async {
    try {
      errorMessage.value = '';
      final request = InvoicePaidRequest(month: month, year: year);
      final response = await _repo.getInvoiceStatus(id: id, request: request);
      invoiceResponse.value = response;
    } catch (e) {
      errorMessage.value = e.toString();
    }
  }

  Future<void> markAsPaid(String id) async {
    try {
      isLoadingMap[id] = true;

      final response = await _repo.markInvoicePaid(id);

      // update UI list
      final index = invoices.indexWhere((i) => i.id.toString() == id);
      if (index != -1) {
        invoices[index].paymentStatus = "paid"; // <-- correct field
        invoices.refresh();
      }

      invoiceResponse.value = response;
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoadingMap[id] = false; // stop loader
    }
  }
}
