import 'dart:async';
import 'dart:io';
import 'package:akf/views/dashboard/invoice_list_screen.dart';
import 'package:akf/views/dashboard/profile_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import '../../constants/app_colors.dart';
import '../../roots/routes.dart';
import '../../viewmodels/dash_board_data_controller.dart';
import '../../viewmodels/selected_index_controller.dart';
import '../../viewmodels/logout_controller.dart';
import '../../widgets/custom_appBar.dart';
import 'home_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final SelectedIndexController _selectedIndexController = Get.put(SelectedIndexController());
  final LogoutController _logoutController = Get.put(LogoutController());

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final Rxn<DateTime> _lastBackPressed = Rxn<DateTime>();

  // Titles for app bar
  final List<String> _titles = [
    "Village Water Supply \n       (ग्राम जल सप्लाई)",
    "Invoice (इनवॉइस)",
    "Profile (प्रोफ़ाइल)",
  ];

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();

    // Ensure DashboardDataController is registered
    if (!Get.isRegistered<DashboardDataController>()) {
      Get.put(DashboardDataController());
    }

    // Initialize pages
    _pages = [
      HomeScreen(),
      InvoiceScreen(),
      ProfileScreen(),
    ];
  }

  Future<bool> _onWillPop() async {
    if (_scaffoldKey.currentState?.isDrawerOpen == true) {
      Navigator.of(context).pop();
      return false;
    }

    if (_selectedIndexController.selectedIndex.value != 0) {
      _selectedIndexController.changeTab(0);
      return false;
    }

    DateTime now = DateTime.now();
    if (_lastBackPressed.value == null ||
        now.difference(_lastBackPressed.value!) > const Duration(seconds: 3)) {
      _lastBackPressed.value = now;
      Fluttertoast.showToast(msg: "Press back again to exit");
      return false;
    }

    return true;
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final drawerWidth = screenWidth * 0.75;
    final iconSize = screenWidth * 0.06;
    final fontSize = screenWidth * 0.04;
    final smallSpacing = screenHeight * 0.01;
    final headerHeight = screenHeight * 0.23;

    return WillPopScope(
      onWillPop: _onWillPop,
      child: Obx(() {
        final index = _selectedIndexController.selectedIndex.value;

        return Scaffold(
          key: _scaffoldKey,
          drawer: index == 0
              ? _buildDrawer(
            drawerWidth: drawerWidth,
            fontSize: fontSize,
            iconSize: iconSize,
            spacing: smallSpacing,
            headerHeight: headerHeight,
          )
              : null,
          appBar: CustomAppBar(
            title: _titles[index],
            showMenu: index == 0,
            onMenuTap: () {
              _scaffoldKey.currentState?.openDrawer();
            },
          ),
          body: _pages[index],
          bottomNavigationBar: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
              ),
              child: BottomNavigationBar(
                currentIndex: index,
                onTap: _selectedIndexController.changeTab,
                type: BottomNavigationBarType.fixed,
                backgroundColor: AppColors.lighterPrimary,
                selectedItemColor: AppColors.primary,
                unselectedItemColor: AppColors.darkGrey,
                showSelectedLabels: true,
                showUnselectedLabels: false, // Cleaner look
                iconSize: 28,
                selectedFontSize: 14,
                unselectedFontSize: 12,
                items: [
                  BottomNavigationBarItem(
                    icon: Icon(
                      index == 0 ? Icons.home_rounded : Icons.home_outlined,
                    ),
                    label: "Home",
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.receipt_long),
                    label: "Invoice",
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(
                      index == 2 ? Icons.person_rounded : Icons.person_outline,
                    ),
                    label: "Profile",
                  ),
                ],
              ),
            ),
          ),

        );
      }),
    );
  }

  Widget _buildDrawer({
    required double drawerWidth,
    required double fontSize,
    required double iconSize,
    required double spacing,
    required double headerHeight,
  }) {
    return SizedBox(
      width: drawerWidth,
      child: Drawer(
        child: Column(
          children: [
            SizedBox(
              height: headerHeight,
              child: const DrawerHeader(
                decoration: BoxDecoration(color: AppColors.primary),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.white,
                          child: Icon(Icons.water_drop, color: AppColors.primary, size: 30),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Water Supply App",
                                style: TextStyle(color: Colors.white, fontSize: 18),
                              ),
                              Text(
                                "Manage water supply efficiently",
                                style: TextStyle(color: Colors.white70, fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _drawerTile(Icons.dashboard, "Dashboard डैशबोर्ड", () {
                    Navigator.pop(context);
                  }, iconSize, fontSize),
                  _drawerTile(Icons.list_alt, "Beneficiaries List लाभार्थी सूची", () {
                    Navigator.pop(context);
                    Get.toNamed(AppRoutes.beneficiary);
                  }, iconSize, fontSize),
                  _drawerTile(Icons.person_add, "Add Beneficiary लाभार्थी जोड़ें", () {
                    Navigator.pop(context);
                  Get.toNamed(AppRoutes.addbeneficiary);}, iconSize, fontSize),
                  _drawerTile(Icons.report, "Reports रिपोर्टों", () {}, iconSize, fontSize),
                  _drawerTile(Icons.settings, "Settings सेटिंग", () {}, iconSize, fontSize),
                ],
              ),
            ),
            SafeArea(
              child: Column(
                children: [
                  const Divider(color: AppColors.borderGrey),
                  ListTile(
                    leading: Icon(Icons.logout, color: AppColors.alertRed, size: iconSize),
                    title: Text("Logout लॉग आउट", style: TextStyle(color: AppColors.alertRed, fontSize: fontSize)),
                    onTap: () {
                      Navigator.pop(context);
                      _showLogoutDialog(context);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _drawerTile(IconData icon, String title, VoidCallback onTap, double iconSize, double fontSize) {
    return ListTile(
      dense: true,
      leading: Icon(icon, color: AppColors.primary, size: iconSize),
      title: Text(title, style: TextStyle(fontSize: fontSize)),
      onTap: onTap,
    );
  }

  void _showLogoutDialog(BuildContext context) {
    if (Platform.isIOS) {
      showCupertinoDialog(
        context: context,
        builder: (context) => CupertinoAlertDialog(
          title: const Text("Confirm Logout"),
          content: const Text("Are you sure you want to logout?"),
          actions: [
            CupertinoDialogAction(
              child: const Text("Cancel"),
              onPressed: () => Navigator.of(context).pop(),
            ),
            CupertinoDialogAction(
              isDestructiveAction: true,
              child: const Text("Logout"),
              onPressed: () {
                Navigator.of(context).pop();
                _logoutController.logoutUser();
              },
            ),
          ],
        ),
      );
    } else {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("Confirm Logout"),
          content: const Text("Are you sure you want to logout?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _logoutController.logoutUser();
              },
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text("Logout"),
            ),
          ],
        ),
      );
    }
  }
}
