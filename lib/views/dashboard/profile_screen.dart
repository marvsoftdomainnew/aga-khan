// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'dart:io';

// import 'package:akf/viewmodels/logout_controller.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';

// import '../../Constants/app_colors.dart';
// import '../../models/responses/login_response.dart'; // Make sure you have User model in LoginResponse

// class ProfileScreen extends StatefulWidget {
//   const ProfileScreen({super.key});

//   @override
//   State<ProfileScreen> createState() => _ProfileScreenState();
// }

// final LogoutController logoutController = Get.put(LogoutController());

// class _ProfileScreenState extends State<ProfileScreen> {
//   User? user;

//   @override
//   void initState() {
//     super.initState();
//     _loadUserData();
//   }

//   Future<void> _loadUserData() async {
//     final prefs = await SharedPreferences.getInstance();
//     final userData = prefs.getString("user"); // 🔹 same key you saved

//     if (userData != null) {
//       setState(() {
//         user = User.fromJson(jsonDecode(userData));
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//     final double padding = size.width * 0.04;
//     final double iconSize = size.width * 0.07;
//     final double avatarRadius = size.width * 0.12;

//     return Scaffold(
//       backgroundColor: AppColors.lightestPrimary,
//       body: Column(
//         children: [
//           // Profile Header Card
//           Container(
//             width: double.infinity,
//             padding: EdgeInsets.all(padding),
//             margin: EdgeInsets.all(padding),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(16),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.05),
//                   blurRadius: 8,
//                   offset: const Offset(0, 4),
//                 ),
//               ],
//             ),
//             child: Row(
//               children: [
//                 CircleAvatar(
//                   radius: avatarRadius,
//                   backgroundColor: Colors.grey[200],
//                   child: Icon(
//                     Icons.person,
//                     size: avatarRadius * 1.2,
//                     color: Colors.grey[700],
//                   ),
//                 ),
//                 SizedBox(width: size.width * 0.04),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         user?.name ?? "User उपयोगकर्ता",
//                         style: TextStyle(
//                           fontSize: size.width * 0.05,
//                           fontWeight: FontWeight.w600,
//                           color: Colors.black87,
//                         ),
//                       ),
//                       SizedBox(height: size.height * 0.005),
//                       Text(
//                         user?.mobile ?? "N/A",
//                         style: TextStyle(
//                           fontSize: size.width * 0.04,
//                           color: Colors.grey[600],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           // Menu List
//           Expanded(
//             child: ListView(
//               padding: EdgeInsets.symmetric(horizontal: padding),
//               children: [
//                 _buildMenuItem(
//                   Icons.account_balance,
//                   "Add Bank Account\nबैंक खाता जोड़ें",
//                   iconSize,
//                 ),
//                 _buildMenuItem(Icons.settings, "Settings\nसेटिंग", iconSize),
//                 _buildMenuItem(
//                   Icons.language,
//                   "Language\nभाषा",
//                   iconSize,
//                   trailing: "English\nअंग्रेज़ी",
//                 ),
//                 _buildMenuItem(
//                   Icons.help,
//                   "Help & Support\nसहायता एवं समर्थन",
//                   iconSize,
//                 ),
//                 _buildMenuItem(Icons.star, "Rate Us\nरेटिंग", iconSize),
//                 _buildMenuItem(Icons.info, "About Us\nविषय में", iconSize),
//                 _buildMenuItem(Icons.qr_code, "QR Code\nक्यू आर", iconSize, onTap: _showQrBottomSheet),
//                 _buildMenuItem(Icons.logout, "Logout\nलॉग आउट", iconSize, isLogout: true),
//                 _buildMenuItem(Icons.qr_code, "QR Code\nक्यू आर", iconSize),
//                 _buildMenuItem(
//                   Icons.logout,
//                   "Logout\nलॉग आउट",
//                   iconSize,
//                   isLogout: true,
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // 🔹 Reusable Menu Tile
//   Widget _buildMenuItem(
//       IconData icon,
//       String title,
//       double iconSize, {
//         String? trailing,
//         bool isLogout = false,
//         VoidCallback? onTap,
//       }) {
//     IconData icon,
//     String title,
//     double iconSize, {
//     String? trailing,
//     bool isLogout = false,
//   }) {
//     return Card(
//       elevation: 0,
//       margin: const EdgeInsets.symmetric(vertical: 6),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: ListTile(
//         contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
//         leading: Icon(
//           icon,
//           color: isLogout ? Colors.red : Colors.blueAccent,
//           size: iconSize,
//         ),
//         title: Text(
//           title,
//           style: TextStyle(
//             fontSize: iconSize * 0.55,
//             fontWeight: FontWeight.w500,
//             color: isLogout ? Colors.red : Colors.black87,
//           ),
//         ),
//         trailing: trailing != null
//             ? Text(
//                 trailing,
//                 style: TextStyle(
//                   fontSize: iconSize * 0.45,
//                   color: Colors.grey[600],
//                 ),
//               )
//             : const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
//         onTap: () {
//           if (isLogout) {
//             _showLogoutDialog();
//           } else {
//             onTap?.call();
//             _showLogoutDialog(context);
//           }
//         },
//       ),
//     );
//   }

//   void _showQrBottomSheet() {
//     if (user == null) return;

//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (context) {
//         return Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Text(
//                 user!.name ?? "N/A",
//                 style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 8),
//               Text(user!.email ?? "No Email"),
//               const SizedBox(height: 8),
//               Text(user!.mobile ?? "No Mobile"),
//               const SizedBox(height: 16),
//               if (user!.qrcode != null)
//                 SizedBox(
//                   height: 200,
//                   child: SingleChildScrollView(
//                     child: SelectableText(
//                       user!.qrcode!,
//                       textAlign: TextAlign.center,
//                     ),
//                   ),
//                 ),
//               const SizedBox(height: 16),
//               ElevatedButton(
//                 onPressed: () => Navigator.pop(context),
//                 child: const Text("Close"),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   void _showLogoutDialog() {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text("Confirm Logout"),
//         content: const Text("Are you sure you want to logout?"),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text("Cancel"),
//           ),
//           TextButton(
//             onPressed: () {
//               Navigator.pop(context);
//               // Call logout logic here
//             },
//             style: TextButton.styleFrom(foregroundColor: Colors.red),
//             child: const Text("Logout"),
//           ),
//         ],
//       ),
//     );
//   void _showLogoutDialog(BuildContext context) {
//     if (Platform.isIOS) {
//       showCupertinoDialog(
//         context: context,
//         builder: (context) => CupertinoAlertDialog(
//           title: const Text("Confirm Logout"),
//           content: const Text("Are you sure you want to logout?"),
//           actions: [
//             CupertinoDialogAction(
//               child: const Text("Cancel"),
//               onPressed: () => Navigator.of(context).pop(),
//             ),
//             CupertinoDialogAction(
//               isDestructiveAction: true,
//               child: const Text("Logout"),
//               onPressed: () {
//                 Navigator.of(context).pop();
//                 logoutController.logoutUser();
//               },
//             ),
//           ],
//         ),
//       );
//     } else {
//       showDialog(
//         context: context,
//         builder: (context) => AlertDialog(
//           title: const Text("Confirm Logout"),
//           content: const Text("Are you sure you want to logout?"),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.of(context).pop(),
//               child: const Text("Cancel"),
//             ),
//             TextButton(
//               onPressed: () {
//                 Navigator.of(context).pop();
//                 logoutController.logoutUser();
//               },
//               style: TextButton.styleFrom(foregroundColor: Colors.red),
//               child: const Text("Logout"),
//             ),
//           ],
//         ),
//       );
//     }
//   }
// }

import 'dart:convert';
import 'dart:io';
import 'package:akf/constants/app_keys.dart';
import 'package:akf/roots/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../Constants/app_colors.dart';
import '../../models/responses/login_response.dart';
import '../../viewmodels/logout_controller.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final LogoutController logoutController = Get.put(LogoutController());
  User? user;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final userData = prefs.getString(AppKeys.user);

    if (userData != null) {
      final decoded = jsonDecode(userData);
      debugPrint("🔍 Raw User Data: $userData");
      decoded.forEach((key, value) {
        debugPrint("➡️ $key: $value");
      });
      setState(() {
        user = User.fromJson(decoded);
      });
    } else {
      debugPrint("⚠️ No user data found in SharedPreferences.");
    }
  }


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
                  backgroundColor: AppColors.lighterGrey,
                  child: Icon(
                    Icons.person,
                    size: avatarRadius * 1.2,
                    color: AppColors.grey,
                  ),
                ),
                SizedBox(width: size.width * 0.04),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user?.name ?? "User उपयोगकर्ता",
                        style: TextStyle(
                          fontSize: size.width * 0.05,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                      SizedBox(height: size.height * 0.003),
                      Text(
                        user?.mobile ?? "*****48768",
                        style: TextStyle(
                          fontSize: size.width * 0.04,
                          color: AppColors.hintTextGrey,
                        ),
                      ),
                      Text(
                        user?.email ?? "******@gmail.com",
                        style: TextStyle(
                          fontSize: size.width * 0.04,
                          color: AppColors.hintTextGrey,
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
                  iconSize,onTap: (){Get.toNamed(AppRoutes.addAccount);}
                ),
                // _buildMenuItem(Icons.settings, "Settings\nसेटिंग", iconSize),
                _buildMenuItem(
                  Icons.language,
                  "Language\nभाषा",
                  iconSize,
                  trailing: "English\nअंग्रेज़ी"
                ),
                _buildMenuItem(
                  Icons.help,
                  "Help & Support\nसहायता एवं समर्थन",
                  iconSize,onTap: (){Get.toNamed(AppRoutes.helpSupport);}
                ),
                _buildMenuItem(Icons.star, "Rate Us\nरेटिंग", iconSize),
                _buildMenuItem(Icons.info, "About Us\nविषय में", iconSize),
                _buildMenuItem(Icons.qr_code, "QR Code\nक्यू आर", iconSize, onTap: _showQrBottomSheet),
                _buildMenuItem(Icons.logout, "Logout\nलॉग आउट", iconSize, isLogout: true),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(
    IconData icon,
    String title,
    double iconSize, {
    String? trailing,
    bool isLogout = false,
    VoidCallback? onTap,
  }) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: Icon(
          icon,
          color: isLogout ? AppColors.alertRed : AppColors.primary,
          size: iconSize,
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: iconSize * 0.55,
            fontWeight: FontWeight.w500,
            color: isLogout ? AppColors.alertRed : AppColors.darkGrey,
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
          } else {
            onTap?.call();
          }
        },
      ),
    );
  }

  void _showQrBottomSheet() {
    if (user == null) return;

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                user!.name ?? "N/A",
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(user!.email ?? "No Email"),
              const SizedBox(height: 8),
              Text(user!.mobile ?? "No Mobile"),
              const SizedBox(height: 16),
              if (user!.qrcode != null)
                SizedBox(
                  height: 200,
                  child: SingleChildScrollView(
                    child: SelectableText(
                      user!.qrcode!,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Close"),
              ),
            ],
          ),
        );
      },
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
