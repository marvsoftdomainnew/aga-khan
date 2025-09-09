import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/snackbar_util.dart';
import '../../viewmodels/benifeciory_controller.dart';
import '../../viewmodels/create_invoice_controller.dart';
import '../../widgets/custom_appBar.dart';
import '../../widgets/custom_floating_button.dart';
import '../../roots/routes.dart';
import '../../constants/app_colors.dart';

class BeneficiaryScreen extends StatefulWidget {
  const BeneficiaryScreen({super.key});

  @override
  State<BeneficiaryScreen> createState() => _BeneficiaryScreenState();
}

class _BeneficiaryScreenState extends State<BeneficiaryScreen> {
  final BeneficiaryController _controller = Get.put(BeneficiaryController());
  final CreateInvoiceController _invoiceController = Get.put(CreateInvoiceController());

  @override
  void initState() {
    super.initState();
    _controller.fetchBeneficiaries();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final screenHeight = size.height;
    final screenWidth = size.width;

    final textSize = screenHeight * 0.016; // Base text size
    final titleSize = screenHeight * 0.022; // Title size
    final iconSize = screenHeight * 0.03; // Icon size
    final paddingValue = screenWidth * 0.03;

    return Scaffold(
      appBar: CustomAppBar(
        title: "Beneficiaries (लाभार्थी)",
        showBack: true,
        onBack: () => Navigator.pop(context),
      ),
      body:Column(children: [
        GestureDetector(
          onTap: () async {
            await _generateInvoice();
          },
          child: Container(
            width: double.infinity,
            margin: EdgeInsets.only(left: 10,right: 10,bottom: 5,top: 10),
            padding: EdgeInsets.symmetric(vertical: screenHeight * 0.015),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(6),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: Text(
              "Create Invoice",
              style: TextStyle(
                fontSize: textSize * 1.2,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
        Expanded(
          child: Obx(() {
            if (_controller.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }

            if (_controller.errorText.value != null) {
              return Center(
                child: Text(
                  _controller.errorText.value!,
                  style: TextStyle(fontSize: textSize, color: AppColors.errorRed),
                ),
              );
            }

            if (_controller.beneficiaries.isEmpty) {
              return Center(
                child: Text(
                  "No beneficiaries found",
                  style: TextStyle(fontSize: textSize),
                ),
              );
            }

            return ListView.builder(
              padding: EdgeInsets.only(
                left: paddingValue,
                right: paddingValue,
                bottom: screenHeight * 0.08,
              ),
              itemCount: _controller.beneficiaries.length,
              itemBuilder: (context, index) {
                final b = _controller.beneficiaries[index];
                return Container(
                  margin: EdgeInsets.symmetric(vertical: screenWidth * 0.015),
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.03,
                    vertical: screenHeight * 0.010,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.lightestPrimary,
                    border: Border.all(color: AppColors.primary, width: 1),
                    borderRadius: BorderRadius.circular(screenWidth * 0.04),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: screenHeight * 0.03,
                        backgroundColor: AppColors.lightPrimary,
                        child: Text(
                          b.name?.isNotEmpty == true
                              ? b.name![0].toUpperCase()
                              : "?",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                            fontSize: textSize,
                          ),
                        ),
                      ),
                      SizedBox(width: screenWidth * 0.04),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              b.name ?? "Unknown",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: titleSize,
                              ),
                            ),
                            SizedBox(height: screenHeight * 0.005),
                            Text(
                              b.mobile ?? "",
                              style: TextStyle(fontSize: textSize),
                            ),
                            Text(
                              b.address ?? "",
                              style: TextStyle(fontSize: textSize * 0.9),
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.arrow_forward_ios, size: iconSize * 0.8),
                    ],
                  ),
                );
              },
            );
          }),
        ),
      ],
      ),
      floatingActionButton: CustomFloatingButton(
        label: "Add Beneficiary",
        icon: Icons.add,
        iconSize: iconSize,
        textSize: screenWidth * 0.045,
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth * 0.04,
          vertical: screenWidth * 0.030,
        ),
        onTap: () {
          Get.toNamed(AppRoutes.addbeneficiary)?.then((_) {
            final controller = Get.find<BeneficiaryController>();
            controller.fetchBeneficiaries();
          });
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Future<void> _generateInvoice() async {
    try {
      await _invoiceController.createInvoiceCont();
      SnackbarUtil.showSuccess("Success", "Invoice generated successfully");
    } catch (e) {
      SnackbarUtil.showError("Error", "Failed to generate invoice");
    }
  }
}

// class BeneficiaryScreen extends StatefulWidget {
//   const BeneficiaryScreen({super.key});
//
//   @override
//   State<BeneficiaryScreen> createState() => _BeneficiaryScreenState();
// }
//
// class _BeneficiaryScreenState extends State<BeneficiaryScreen> {
//   final BeneficiaryController _controller = Get.put(BeneficiaryController());
//   final CreateInvoiceController _invoiceController = Get.put(CreateInvoiceController());
//
//   @override
//   void initState() {
//     super.initState();
//     _controller.fetchBeneficiaries();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//     final screenHeight = size.height;
//     final screenWidth = size.width;
//
//     final textSize = screenHeight * 0.016;
//     final titleSize = screenHeight * 0.022;
//     final iconSize = screenHeight * 0.03;
//     final paddingValue = screenWidth * 0.03;
//
//     return Scaffold(
//       appBar: CustomAppBar(
//         title: "Beneficiaries (लाभार्थी)",
//         showBack: true,
//         onBack: () => Navigator.pop(context),
//       ),
//       body: Obx(() {
//         if (_controller.isLoading.value) {
//           return const Center(child: CircularProgressIndicator());
//         }
//
//         if (_controller.errorText.value != null) {
//           return Center(
//             child: Text(
//               _controller.errorText.value!,
//               style: TextStyle(fontSize: textSize, color: AppColors.errorRed),
//             ),
//           );
//         }
//
//         if (_controller.beneficiaries.isEmpty) {
//           return Center(
//             child: Text(
//               "No beneficiaries found",
//               style: TextStyle(fontSize: textSize),
//             ),
//           );
//         }
//
//         return SafeArea(
//           bottom: true,
//           child: ListView.builder(
//             padding: EdgeInsets.only(
//               left: paddingValue,
//               right: paddingValue,
//               bottom: screenHeight * 0.08,
//             ),
//             itemCount: _controller.beneficiaries.length + 1, // +1 for button
//             itemBuilder: (context, index) {
//               if (index == 0) {
//                 // Top Button
//                 return Container(
//                   margin: EdgeInsets.symmetric(
//                     vertical: screenWidth * 0.02,
//                   ),
//                   width: double.infinity,
//                   child: ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: AppColors.primary,
//                       padding: EdgeInsets.symmetric(
//                         vertical: screenHeight * 0.015,
//                       ),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                     onPressed: () async {
//                       await _generateInvoice();
//                     },
//                     child: Text(
//                       "Create Invoice",
//                       style: TextStyle(
//                         fontSize: textSize * 1.2,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ),
//                 );
//               }
//
//               final b = _controller.beneficiaries[index - 1];
//               return Container(
//                 margin: EdgeInsets.symmetric(vertical: screenWidth * 0.015),
//                 padding: EdgeInsets.symmetric(
//                   horizontal: screenWidth * 0.03,
//                   vertical: screenHeight * 0.010,
//                 ),
//                 decoration: BoxDecoration(
//                   color: AppColors.lightestPrimary,
//                   border: Border.all(color: AppColors.primary, width: 1),
//                   borderRadius: BorderRadius.circular(screenWidth * 0.04),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.05),
//                       blurRadius: 4,
//                       offset: const Offset(0, 2),
//                     ),
//                   ],
//                 ),
//                 child: Row(
//                   children: [
//                     CircleAvatar(
//                       radius: screenHeight * 0.03,
//                       backgroundColor: AppColors.lightPrimary,
//                       child: Text(
//                         b.name?.isNotEmpty == true
//                             ? b.name![0].toUpperCase()
//                             : "?",
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           color: AppColors.primary,
//                           fontSize: textSize,
//                         ),
//                       ),
//                     ),
//                     SizedBox(width: screenWidth * 0.04),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             b.name ?? "Unknown",
//                             style: TextStyle(
//                               fontWeight: FontWeight.bold,
//                               fontSize: titleSize,
//                             ),
//                           ),
//                           SizedBox(height: screenHeight * 0.005),
//                           Text(
//                             b.mobile ?? "",
//                             style: TextStyle(fontSize: textSize),
//                           ),
//                           Text(
//                             b.address ?? "",
//                             style: TextStyle(fontSize: textSize * 0.9),
//                             maxLines: 3,
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                         ],
//                       ),
//                     ),
//                     Icon(Icons.arrow_forward_ios, size: iconSize * 0.8),
//                   ],
//                 ),
//               );
//             },
//           ),
//         );
//       }),
//       floatingActionButton: CustomFloatingButton(
//         label: "Add Beneficiary",
//         icon: Icons.add,
//         iconSize: iconSize,
//         textSize: screenWidth * 0.045,
//         padding: EdgeInsets.symmetric(
//           horizontal: screenWidth * 0.04,
//           vertical: screenWidth * 0.030,
//         ),
//         onTap: () {
//           Get.toNamed(AppRoutes.addbeneficiary)?.then((_) {
//             final controller = Get.find<BeneficiaryController>();
//             controller.fetchBeneficiaries(); // Refresh list
//           });
//         },
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
//     );
//   }
//
//   Future<void> _generateInvoice() async {
//     try {
//       await _invoiceController.createInvoiceCont();
//       SnackbarUtil.showSuccess("Success", "Invoice generated successfully");
//     } catch (e) {
//       SnackbarUtil.showError("Error", "Failed to generate invoice");
//     }
//   }
// }


