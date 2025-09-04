import 'package:akf/roots/routes.dart';
import 'package:akf/widgets/custom_button_widget.dart';
import 'package:akf/widgets/custom_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../Constants/app_colors.dart';
import 'package:get/get.dart';

import '../../viewmodels/login_controller.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final LoginController loginController = Get.put(LoginController());

  final TextEditingController _mobileNumberController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _obscured = true;
  final textFieldFocusNode = FocusNode();

  void _toggleObscured() {
    setState(() {
      _obscured = !_obscured;
      if (textFieldFocusNode.hasPrimaryFocus) return;
      textFieldFocusNode.canRequestFocus = false;
    });
  }

  void _login() {
    if (_formKey.currentState!.validate()) {
      loginController.login(
        _mobileNumberController.text.trim(),
        _passwordController.text.trim(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final screenHeight = mediaQuery.size.height;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
          child: SizedBox(
            height: screenHeight, // Make sure content fills screen
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: screenHeight * 0.08),
                  Image.asset(
                    'assets/hargharjal.jpg',
                    width: screenWidth * 0.4,
                  ),
                  SizedBox(height: screenHeight * 0.03),
                  Text(
                    'कृपया लॉगिन करें',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: screenWidth * 0.05,
                      color: AppColors.primary,
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.04),

                  // Mobile Number
                  CustomTextFieldWidget(
                    controller: _mobileNumberController,
                    hintText: "Enter Mobile No. (मोबाइल नंबर दर्ज करें)",
                    icon: Icons.phone_android,
                    maxLength: 10,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    inputType: TextInputType.phone,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your mobile number (कृपया अपना मोबाइल नंबर दर्ज करें)';
                      }
                      if (value.length != 10) {
                        return 'Mobile number must be 10 digits (मोबाइल नंबर 10 अंकों का होना चाहिए)';
                      }
                      return null;
                    },

                  ),
                  SizedBox(height: screenHeight * 0.02),

                  // Password
                  CustomTextFieldWidget(
                    controller: _passwordController,
                    hintText: "Enter Password (पासवर्ड दर्ज करें)",
                    icon: Icons.lock,
                    isPassword: true,
                    obscured: _obscured,
                    toggleObscured: _toggleObscured,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password (कृपया अपना पासवर्ड दर्ज करें)';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters (पासवर्ड कम से कम 6 अक्षरों का होना चाहिए)';
                      }
                      // if (!RegExp(r'(?=.*[A-Z])').hasMatch(value)) {
                      //   return 'Password must contain at least one capital letter (पासवर्ड में कम से कम एक बड़े अक्षर का होना चाहिए)';
                      // }
                      // if (!RegExp(r'(?=.*[0-9])').hasMatch(value)) {
                      //   return 'Password must contain at least one number (पासवर्ड में कम से कम एक अंक होना चाहिए)';
                      // }
                      // if (!RegExp(r'(?=.*[!@#$%^&*(),.?":{}|<>])').hasMatch(value)) {
                      //   return 'Password must contain at least one symbol (पासवर्ड में कम से कम एक प्रतीक होना चाहिए)';
                      // }
                      return null;
                    },

                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () {
                          Get.toNamed(AppRoutes.forgot);
                        },
                        child: Text(
                          'Forgot Password?\n(पासवर्ड भूल गए)',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: screenWidth * 0.035,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: screenHeight * 0.08),

                  // Login Button
                  Obx(() {
                    return CustomButtonWidget(
                      label: 'Login (लॉग इन करें)',
                      onPressed: _login,
                      height: screenHeight * 0.06,
                      isLoading: loginController.isLoading.value,
                    );
                  }),
                  SizedBox(height: screenHeight * 0.01),

                  // Create Account Button
                  TextButton(
                    onPressed: () {
                      Get.toNamed(AppRoutes.registration);
                    },
                    child: Text(
                      'Create Account\n(खाता बनाएं)',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: screenWidth * 0.035,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
