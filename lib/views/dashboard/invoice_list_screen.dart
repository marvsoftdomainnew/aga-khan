// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:get/get.dart';
// import '../../constants/app_colors.dart';
// import '../../viewmodels/invoice_controller.dart';
// import '../../viewmodels/paid_invoice_controller.dart';
// import '../../widgets/invoice_filter_buttons.dart';

// class InvoiceScreen extends StatelessWidget {
//   const InvoiceScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final invoiceController = Get.put(InvoiceController());
//     final paidController = Get.put(PaidInvoiceController());
//     invoiceController.fetchInvoices();

//     final RxString selectedFilter = "All".obs;

//     List filterInvoices(String filter) {
//       if (filter == "All") return invoiceController.invoices;
//       return invoiceController.invoices
//           .where(
//             (invoice) =>
//                 invoice.paymentStatus.toLowerCase() == filter.toLowerCase(),
//           )
//           .toList();
//     }

//     void showInvoicePopup(invoice) {
//       bool showUploadedQR = false;
//       showDialog(
//         context: context,
//         builder: (_) => Dialog(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//           child: StatefulBuilder(
//             builder: (context, setState) => Padding(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Text(
//                     invoice.customerName,
//                     style: const TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   Text(
//                     "Amount: ₹${invoice.amount}",
//                     style: const TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   SvgPicture.string(
//                     showUploadedQR ? invoice.uploadqr : invoice.qrcode,
//                     width: 200,
//                     height: 200,
//                   ),
//                   const SizedBox(height: 20),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     children: [
//                       _dialogButton(
//                         text: "Cancel",
//                         color: Colors.redAccent,
//                         onTap: () => Navigator.of(context).pop(),
//                       ),
//                       _dialogButton(
//                         text: "Upload",
//                         color: Colors.green,
//                         onTap: () => setState(() => showUploadedQR = true),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       );
//     }

//     return Scaffold(
//       backgroundColor: AppColors.white,
//       body: Column(
//         children: [
//           Obx(
//             () => InvoiceFilterButtons(
//               selectedFilter: selectedFilter.value,
//               onFilterSelected: (filter) => selectedFilter.value = filter,
//             ),
//           ),
//           Expanded(
//             child: Obx(() {
//               if (invoiceController.isLoading.value) {
//                 return const Center(
//                   child: CircularProgressIndicator(color: Colors.indigo),
//                 );
//               }

//               final filtered = filterInvoices(selectedFilter.value);

//               if (filtered.isEmpty) {
//                 return const Center(
//                   child: Text(
//                     "No Invoices Found",
//                     style: TextStyle(fontSize: 18, color: Colors.grey),
//                   ),
//                 );
//               }

//               return RefreshIndicator(
//                 color: Colors.indigo,
//                 onRefresh: () => invoiceController.fetchInvoices(),
//                 child: ListView.builder(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 16,
//                     vertical: 12,
//                   ),
//                   itemCount: filtered.length,
//                   itemBuilder: (context, index) => _InvoiceItem(
//                     filtered[index],
//                     showInvoicePopup,
//                     paidController,
//                   ),
//                 ),
//               );
//             }),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _dialogButton({
//     required String text,
//     required Color color,
//     required VoidCallback onTap,
//   }) => ElevatedButton(
//     style: ElevatedButton.styleFrom(
//       backgroundColor: color,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
//     ),
//     onPressed: onTap,
//     child: Text(
//       text,
//       style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//     ),
//   );
// }

// class _InvoiceItem extends StatelessWidget {
//   final dynamic invoice;
//   final Function(dynamic) onTapPopup;
//   final PaidInvoiceController paidController;

//   const _InvoiceItem(this.invoice, this.onTapPopup, this.paidController);

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     Color statusColor;
//     Color statusTextColor;

//     switch (invoice.paymentStatus.toLowerCase()) {
//       case "paid":
//         statusColor = Colors.green.withOpacity(0.1);
//         statusTextColor = Colors.green.shade800;
//         break;
//       case "pending":
//         statusColor = Colors.orange.withOpacity(0.1);
//         statusTextColor = Colors.orange.shade800;
//         break;
//       default:
//         statusColor = Colors.red.withOpacity(0.1);
//         statusTextColor = Colors.red.shade800;
//     }

//     return InkWell(
//       onTap: invoice.paymentStatus.toLowerCase() != "paid"
//           ? () => onTapPopup(invoice)
//           : null,
//       borderRadius: BorderRadius.circular(16),
//       child: Container(
//         margin: const EdgeInsets.symmetric(vertical: 6),
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: AppColors.lightestPrimary,
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(color: AppColors.primary, width: 1.5),
//           boxShadow: const [
//             BoxShadow(
//               color: Colors.black12,
//               blurRadius: 2,
//               offset: Offset(0, 1),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Expanded(
//                   child: Text(
//                     invoice.customerName,
//                     style: const TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w700,
//                       letterSpacing: 0.2,
//                     ),
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                 ),
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 10,
//                     vertical: 4,
//                   ),
//                   decoration: BoxDecoration(
//                     color: statusColor,
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: Text(
//                     invoice.paymentStatus,
//                     style: TextStyle(
//                       color: statusTextColor,
//                       fontWeight: FontWeight.bold,
//                       fontSize: 12,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 10),
//             Text(
//               "Invoice : ${invoice.invoiceNumber}",
//               style: theme.textTheme.bodyMedium?.copyWith(
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//             const SizedBox(height: 4),
//             Text(
//               "Month & Year: ${invoice.invoiceMonth} ${invoice.invoiceYear}",
//               style: theme.textTheme.bodyMedium?.copyWith(
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//             const SizedBox(height: 4),
//             Text(
//               "Amount: ₹${invoice.amount}",
//               style: theme.textTheme.bodyMedium?.copyWith(
//                 fontWeight: FontWeight.w600,
//                 color: Colors.indigo.shade700,
//               ),
//             ),
//             const SizedBox(height: 4),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   "Invoice Date: ${invoice.invoiceDate}",
//                   style: theme.textTheme.bodySmall?.copyWith(
//                     color: Colors.grey[600],
//                     fontWeight: FontWeight.w400,
//                   ),
//                 ),
//                 if (invoice.paymentStatus.toLowerCase() != "paid")
//                   Obx(() {
//                     final loading =
//                         paidController.isLoadingMap[invoice.id.toString()] ?? false;
//                     return ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.indigo,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(100),
//                         ),
//                         minimumSize: const Size(0, 32),
//                       ),
//                       onPressed: loading
//                           ? null // disable button while loading
//                           : () async => await paidController.markAsPaid(
//                               invoice.id.toString(),
//                             ),
//                       child: loading
//                           ? const SizedBox(
//                               width: 16,
//                               height: 16,
//                               child: CircularProgressIndicator(
//                                 strokeWidth: 2,
//                                 color: Colors.white,
//                               ),
//                             )
//                           : const Text(
//                               "Mark as Paid",
//                               style: TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 color: Colors.white,
//                               ),
//                             ),
//                     );
//                   }),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
























import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../constants/app_colors.dart';
import '../../viewmodels/invoice_controller.dart';
import '../../viewmodels/paid_invoice_controller.dart';
import '../../widgets/invoice_filter_buttons.dart';

class InvoiceScreen extends StatelessWidget {
  const InvoiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final invoiceController = Get.put(InvoiceController());
    final paidController = Get.put(PaidInvoiceController());

    invoiceController.fetchInvoices();

    final RxString selectedFilter = "All".obs;

    List filterInvoices(String filter) {
      if (filter == "All") return invoiceController.invoices;
      return invoiceController.invoices
          .where(
            (invoice) => invoice.paymentStatus.toLowerCase() == filter.toLowerCase(),
          )
          .toList();
    }

    void showInvoicePopup(invoice) {
      bool showUploadedQR = false;
      showDialog(
        context: context,
        builder: (_) => Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: StatefulBuilder(
            builder: (context, setState) => Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    invoice.customerName,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Amount: ₹${invoice.amount}",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 20),
                  SvgPicture.string(
                    showUploadedQR ? invoice.uploadqr : invoice.qrcode,
                    width: 200,
                    height: 200,
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _dialogButton(
                        text: "Cancel",
                        color: Colors.redAccent,
                        onTap: () => Navigator.of(context).pop(),
                      ),
                      _dialogButton(
                        text: "Upload",
                        color: Colors.green,
                        onTap: () => setState(() => showUploadedQR = true),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          Obx(
            () => InvoiceFilterButtons(
              selectedFilter: selectedFilter.value,
              onFilterSelected: (filter) => selectedFilter.value = filter,
            ),
          ),
          Expanded(
            child: Obx(() {
              if (invoiceController.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(color: Colors.indigo),
                );
              }

              final filtered = filterInvoices(selectedFilter.value);

              if (filtered.isEmpty) {
                return const Center(
                  child: Text(
                    "No Invoices Found",
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                );
              }

              return RefreshIndicator(
                color: Colors.indigo,
                onRefresh: () => invoiceController.fetchInvoices(),
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) => _InvoiceItem(
                    filtered[index],
                    showInvoicePopup,
                    paidController,
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _dialogButton({
    required String text,
    required Color color,
    required VoidCallback onTap,
  }) =>
      ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        ),
        onPressed: onTap,
        child: Text(
          text,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      );
}

class _InvoiceItem extends StatelessWidget {
  final dynamic invoice;
  final Function(dynamic) onTapPopup;
  final PaidInvoiceController paidController;

  const _InvoiceItem(this.invoice, this.onTapPopup, this.paidController);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    Color statusColor;
    Color statusTextColor;

    switch (invoice.paymentStatus.toLowerCase()) {
      case "paid":
        statusColor = Colors.green.withOpacity(0.1);
        statusTextColor = Colors.green.shade800;
        break;
      case "pending":
        statusColor = Colors.orange.withOpacity(0.1);
        statusTextColor = Colors.orange.shade800;
        break;
      default:
        statusColor = Colors.red.withOpacity(0.1);
        statusTextColor = Colors.red.shade800;
    }

    return InkWell(
      onTap: invoice.paymentStatus.toLowerCase() != "paid"
          ? () => onTapPopup(invoice)
          : null,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.lightestPrimary,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.primary, width: 1.5),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 2,
              offset: Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    invoice.customerName,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.2,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    invoice.paymentStatus,
                    style: TextStyle(
                      color: statusTextColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              "Invoice : ${invoice.invoiceNumber}",
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              "Month & Year: ${invoice.invoiceMonth} ${invoice.invoiceYear}",
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              "Amount: ₹${invoice.amount}",
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: Colors.indigo.shade700,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Invoice Date: ${invoice.invoiceDate}",
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w400,
                  ),
                ),
                if (invoice.paymentStatus.toLowerCase() != "paid")
                  Obx(() {
                    final loading =
                        paidController.isLoadingMap[invoice.id.toString()] ?? false;
                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(100),
                        ),
                        minimumSize: const Size(0, 32),
                      ),
                      onPressed: loading
                          ? null
                          : () async => await paidController.markAsPaid(
                              invoice.id.toString(),
                            ),
                      child: loading
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Text(
                              "Mark as Paid",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                    );
                  }),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
