import 'dart:async';
import 'dart:io';
import 'package:akf/views/dashboard/invoice_screen.dart';
import 'package:akf/views/dashboard/profile_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import '../../constants/app_colors.dart';
import '../../roots/routes.dart';
import '../../viewmodels/dashboard_data_controller.dart';
import '../../viewmodels/selected_index_controller.dart';
import '../../viewmodels/logout_controller.dart';
import '../../widgets/custom_appBar.dart';
import '../../widgets/custom_floating_button.dart';
import 'home_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final SelectedIndexController _selectedIndexController = Get.put(SelectedIndexController());
  final LogoutController _logoutController = Get.put(LogoutController());
  final DashboardDataController _dashboardController = Get.put(DashboardDataController());
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final List<String> _titles = [
    "Village Water Supply \n       ग्राम जल सप्लाई",
    "Invoice",
    "Profile",
  ];

  final List<Widget> _pages = [
    HomeScreen(),
    InvoiceScreen(),
    ProfileScreen(),
  ];


  @override
  void initState() {
    super.initState();
    _dashboardController.fetchDashboardData();
  }

  @override
  void dispose() {
    super.dispose();
  }

  final Rxn<DateTime> _lastBackPressed = Rxn<DateTime>();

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
    final hearderHight = screenHeight * 0.23;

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
            headerHeight: hearderHight,
          )
              : null,
          appBar: CustomAppBar(
            title: _titles[index],
            showMenu: index == 0,
            onMenuTap: () {
              _scaffoldKey.currentState?.openDrawer();
            },
          ),
          body: Stack(
            children: [
              _pages[index],
              if (index == 0)
                Positioned(
                  bottom: 15,
                  right: 15,
                  child: Center(
                    child: CustomFloatingButton(
                      label: "Beneficiaries",
                      textSize: screenWidth * 0.045,
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.04,
                        vertical: screenWidth * 0.030,
                      ),
                      onTap: () {
                        Get.toNamed(AppRoutes.beneficiary);
                      },
                    ),
                  ),
                ),
            ],
          ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: index,
            backgroundColor: AppColors.lightPrimary,
            onTap: _selectedIndexController.changeTab,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: AppColors.primary,
            unselectedItemColor: AppColors.black,
            items: [
              BottomNavigationBarItem(
                icon: Icon(index == 0 ? Icons.home_rounded : Icons.home_outlined),
                label: "Home",
              ),
              BottomNavigationBarItem(
                icon: Icon(index == 1 ? Icons.shopping_cart_rounded : Icons.shopping_cart_outlined),
                label: "Invoice",
              ),
              BottomNavigationBarItem(
                icon: Icon(index == 2 ? Icons.person : Icons.person_outlined),
                label: "Profile",
              ),
            ],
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
            // Static Drawer Header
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
                          child: Icon(Icons.water_drop,
                              color: AppColors.primary, size: 30),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Water Supply App",
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 18)),
                              Text(
                                "Manage water supply efficiently",
                                style: TextStyle(
                                    color: Colors.white70, fontSize: 14),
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

            // Drawer Items
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _drawerTile(Icons.dashboard, "Dashboard डैशबोर्ड", () {
                    Navigator.pop(context);
                  }, iconSize, fontSize),
                  // _drawerTile(Icons.contacts, "Add Connection कनेक्शन जोड़ें", () {
                  // }, iconSize, fontSize),
                  _drawerTile(Icons.beenhere_outlined,
                      "Beneficiary Details लाभार्थी विवरण", () {
                      }, iconSize, fontSize),
                  _drawerTile(Icons.report, "Reports रिपोर्टों", () {
                  }, iconSize, fontSize),
                  _drawerTile(Icons.dashboard, "Settings सेटिंग", () {
                  }, iconSize, fontSize),
                ],
              ),
            ),

            // Logout
            SafeArea(
              child: Column(
                children: [
                  const Divider(color: AppColors.borderGrey),
                  ListTile(
                    leading: Icon(Icons.logout, color: Colors.red, size: iconSize),
                    title: Text(
                      "Logout लॉग आउट",
                      style: TextStyle(color: Colors.red, fontSize: fontSize),
                    ),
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

  Widget _drawerTile(
      IconData icon, String title, VoidCallback onTap, double iconSize, double fontSize) {
    return ListTile(
      dense: true,
      leading: Icon(icon, color: AppColors.primary, size: iconSize),
      title: Text(title, style: TextStyle(fontSize: fontSize)),
      onTap: onTap,
    );
  }

}
