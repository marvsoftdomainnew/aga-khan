
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../viewmodels/benifeciory_controller.dart';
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
      body: Obx(() {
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

        return SafeArea(
          bottom: true,
          child: ListView.builder(
            padding: EdgeInsets.only(left: paddingValue,right: paddingValue,
              bottom: screenHeight * 0.08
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
          ),
        );
      }),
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
            controller.fetchBeneficiaries(); // Refresh list
          });
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}

