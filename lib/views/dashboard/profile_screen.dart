import 'dart:io';

import 'package:akf/viewmodels/logout_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../Constants/app_colors.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

final LogoutController logoutController = Get.put(LogoutController());

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double padding = size.width * 0.04;
    final double iconSize = size.width * 0.07;
    final double avatarRadius = size.width * 0.12;

    return Scaffold(
      backgroundColor: AppColors.lightestPrimary,
      body: Column(
        children: [
          // Profile Header Card
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(padding),
            margin: EdgeInsets.all(padding),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: avatarRadius,
                  backgroundColor: Colors.grey[200],
                  child: Icon(
                    Icons.person,
                    size: avatarRadius * 1.2,
                    color: Colors.grey[700],
                  ),
                ),
                SizedBox(width: size.width * 0.04),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "User उपयोगकर्ता",
                        style: TextStyle(
                          fontSize: size.width * 0.05,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      SizedBox(height: size.height * 0.005),
                      Text(
                        "9453306043",
                        style: TextStyle(
                          fontSize: size.width * 0.04,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Menu List
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: padding),
              children: [
                _buildMenuItem(
                  Icons.account_balance,
                  "Add Bank Account\nबैंक खाता जोड़ें",
                  iconSize,
                ),
                _buildMenuItem(Icons.settings, "Settings\nसेटिंग", iconSize),
                _buildMenuItem(
                  Icons.language,
                  "Language\nभाषा",
                  iconSize,
                  trailing: "English\nअंग्रेज़ी",
                ),
                _buildMenuItem(
                  Icons.help,
                  "Help & Support\nसहायता एवं समर्थन",
                  iconSize,
                ),
                _buildMenuItem(Icons.star, "Rate Us\nरेटिंग", iconSize),
                _buildMenuItem(Icons.info, "About Us\nविषय में", iconSize),
                _buildMenuItem(Icons.qr_code, "QR Code\nक्यू आर", iconSize),
                _buildMenuItem(
                  Icons.logout,
                  "Logout\nलॉग आउट",
                  iconSize,
                  isLogout: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Reusable Menu Tile
  Widget _buildMenuItem(
    IconData icon,
    String title,
    double iconSize, {
    String? trailing,
    bool isLogout = false,
  }) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: Icon(
          icon,
          color: isLogout ? Colors.red : Colors.blueAccent,
          size: iconSize,
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: iconSize * 0.55,
            fontWeight: FontWeight.w500,
            color: isLogout ? Colors.red : Colors.black87,
          ),
        ),
        trailing: trailing != null
            ? Text(
                trailing,
                style: TextStyle(
                  fontSize: iconSize * 0.45,
                  color: Colors.grey[600],
                ),
              )
            : const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        onTap: () {
          if (isLogout) {
            _showLogoutDialog(context);
          }
        },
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
                logoutController.logoutUser();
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
                logoutController.logoutUser();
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
