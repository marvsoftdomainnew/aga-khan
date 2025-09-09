import 'package:akf/widgets/custom_appBar.dart';
import 'package:akf/widgets/custom_button_widget.dart';
import 'package:akf/widgets/custom_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double padding = size.width * 0.05;
    final double textSize = size.width * 0.040;

    final TextEditingController emailController = TextEditingController();

    return Scaffold(
      appBar: CustomAppBar(
        title: "Forgot Password\nपासवर्ड भूल गए",
        showBack: true,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFb9e3fe),
              Color(0xFFdff1ff),
              Color(0xFFf0f8ff),
            ],
            stops: [0.0, 0.5, 1.0],
          ),
        ),
        child: SingleChildScrollView(
          padding: EdgeInsets.all(padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: size.height * 0.03),
              Text(
                "Enter your email to reset your password\nअपना पासवर्ड रीसेट करने के लिए अपना ईमेल दर्ज करें",
                style: TextStyle(
                  fontSize: textSize,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: size.height * 0.05),

              CustomTextFieldWidget(
                controller: emailController,
                hintText: "Enter Email (ईमेल दर्ज करें)",
                icon: Icons.email,
                inputType: TextInputType.emailAddress,
                validator: (v) {
                  if (v == null || v.isEmpty) {
                    return "Enter your email (अपना ईमेल दर्ज करें)";
                  }
                  final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                  return emailRegex.hasMatch(v)
                      ? null
                      : "Enter valid email (मान्य ईमेल दर्ज करें)";
                },
              ),
              SizedBox(height: size.height * 0.04),
              Center(
                child: CustomButtonWidget(
                  label: "Reset Password (पासवर्ड रीसेट करें)",
                  onPressed: () {
                    Fluttertoast.showToast(
                      msg:
                      "Password reset link sent to ${emailController.text}",
                      backgroundColor: Colors.green,
                      textColor: Colors.white,
                    );
                  },
                  width: double.infinity,
                  height: size.height * 0.06,
                  fontSize: textSize,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
