// import 'package:get/get.dart';
// import 'package:dio/dio.dart';
// import '../models/responses/invoice_response.dart';
// import '../repositories/invoice_repo.dart';
// import '../utils/snackbar_util.dart';

// class InvoiceController extends GetxController {
//   final InvoiceRepository repository = InvoiceRepository();

//   final isLoading = false.obs;
//   final invoices = <Invoice>[].obs;

//   Future<void> fetchInvoices() async {
//     isLoading.value = true;

//     try {
//       final InvoiceResponse response = await repository.getInvoices();

//       if (response.status == 200) {
//         if (response.invoices.isNotEmpty) {
//           invoices.assignAll(response.invoices);
//         } else {
//           SnackbarUtil.showError("No Data", "No invoices found.");
//         }
//       } else {
//         SnackbarUtil.showError(
//           "Error",
//           "Failed to load invoices (status: ${response.status})",
//         );
//       }
//     } on DioException catch (e) {
//       final message = e.response?.data?['message'] ?? e.message ?? "API error";
//       SnackbarUtil.showError("Error", message);
//     } catch (e) {
//       SnackbarUtil.showError("Error", "Unexpected error: $e");
//     } finally {
//       isLoading.value = false;
//     }
//   }
// }





import 'package:get/get.dart';
import 'package:dio/dio.dart';
import '../models/responses/invoice_response.dart';
import '../repositories/invoice_repo.dart';
import '../utils/snackbar_util.dart';

class InvoiceController extends GetxController {
  final InvoiceRepository repository = InvoiceRepository();

  final isLoading = false.obs;
  final invoices = <Invoice>[].obs;

  Future<void> fetchInvoices() async {
    isLoading.value = true;

    try {
      final InvoiceResponse response = await repository.getInvoices();

      if (response.status == 200) {
        if (response.invoices.isNotEmpty) {
          invoices.assignAll(response.invoices);
        } else {
          SnackbarUtil.showError("No Data", "No invoices found.");
        }
      } else {
        SnackbarUtil.showError(
          "Error",
          "Failed to load invoices (status: ${response.status})",
        );
      }
    } on DioException catch (e) {
      final message = e.response?.data?['message'] ?? e.message ?? "API error";
      SnackbarUtil.showError("Error", message);
    } catch (e) {
      SnackbarUtil.showError("Error", "Unexpected error: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
