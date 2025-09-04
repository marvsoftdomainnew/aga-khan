import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constants/app_keys.dart';
import '../../services/sharedpreferences_service.dart';
import '../../viewmodels/dash_board_data_controller.dart';
import '../../widgets/custom_floating_button.dart';
import 'benifeciory_screen.dart'; // Import your custom button

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final DashboardDataController _dashboardController;

  @override
  void initState() {
    super.initState();

    // Ensure the controller is registered before using it
    if (!Get.isRegistered<DashboardDataController>()) {
      _dashboardController = Get.put(DashboardDataController());
    } else {
      _dashboardController = Get.find<DashboardDataController>();
    }

    // Fetch dashboard data
    _dashboardController.fetchDashboardData();
    _getToken(); // Optional: debug token
  }

  Future<void> _getToken() async {
    final prefs = await SharedPreferencesService.getInstance();
    final token = prefs.getString(AppKeys.token);
    debugPrint("🔑 Token: $token");
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double cardHeight = size.height * 0.12;
    final double fontSize = size.width * 0.04;

    return Scaffold(
      body: Stack(
        children: [
          Obx(() {
            if (_dashboardController.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }

            final data = _dashboardController.dashboardData.value;

            return SingleChildScrollView(
              padding: EdgeInsets.all(size.width * 0.04),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: size.height * 0.03),
                  _buildCollectionDetails(
                    cardHeight,
                    fontSize,
                    totalUsers: data?.beneficiaries?.toString() ?? "0",
                    billedAmount: data?.billedAmount ?? "0",
                    collectedAmount: data?.collectAmount?.toString() ?? "0",
                    dueAmount: data?.dueAmount?.toString() ?? "0",
                  ),
                  SizedBox(height: size.height * 0.04),
                ],
              ),
            );
          }),

          // Custom Floating Button at bottom-right
         Padding(
           padding: const EdgeInsets.only(bottom: 8.0),
           child: Align(
                alignment: Alignment.bottomRight,
                child: CustomFloatingButton(
                  label: "Add Connection", // Your button label
                  icon: Icons.add,          // Optional icon
                  onTap: () {
                    // Handle button tap here
                    // debugPrint("Floating button tapped");
                    // // You can navigate to another screen:
                    Get.to(() => BeneficiaryScreen());
                  },
                ),
              ),
         ),
        ],
      ),
    );
  }

  /// Collection Details Section
  Widget _buildCollectionDetails(
      double cardHeight,
      double fontSize, {
        required String totalUsers,
        required String billedAmount,
        required String collectedAmount,
        required String dueAmount,
      }) {
    return Column(
      children: [
        Row(
          children: [
            _buildCollectionCard(
                'Total Users \n कुल उपयोगकर्ता', totalUsers, Colors.blueAccent, cardHeight, fontSize),
            _buildCollectionCard(
                'Billed Amount \n बिल राशि', billedAmount, Colors.orangeAccent, cardHeight, fontSize),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            _buildCollectionCard(
                'Collected Amount \n एकत्रित राशि', collectedAmount, Colors.green, cardHeight, fontSize),
            _buildCollectionCard(
                'Due Amount \n बकाया राशि', dueAmount, Colors.red, cardHeight, fontSize),
          ],
        ),
      ],
    );
  }

  Widget _buildCollectionCard(
      String title, String value, Color color, double height, double fontSize) {
    return Expanded(
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 4,
        child: Container(
          height: height,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(title,
                  style: TextStyle(color: Colors.white, fontSize: fontSize),
                  textAlign: TextAlign.center),
              SizedBox(height: height * 0.05),
              Text(
                value,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: fontSize + 4,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
