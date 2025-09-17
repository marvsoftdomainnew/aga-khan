import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../Constants/app_colors.dart';

class CustomTextFieldWidget extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final IconData icon;
  final bool isPassword;
  final bool? obscured;
  final VoidCallback? toggleObscured;
  final String? Function(String?)? validator;
  final TextInputType? inputType;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormatters;
  final Color? borderColor;
  final String? selectedMission;

  const CustomTextFieldWidget({
    super.key,
    required this.controller,
    required this.hintText,
    required this.icon,
    this.isPassword = false,
    this.obscured,
    this.toggleObscured,
    this.validator,
    this.inputType,
    this.maxLength,
    this.inputFormatters,
    this.borderColor,
    this.selectedMission,
  });

  @override
  __CustomTextFieldState createState() => __CustomTextFieldState();
}

class __CustomTextFieldState extends State<CustomTextFieldWidget> {
  final textFieldFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    final Color effectiveBorderColor =
        widget.borderColor ?? AppColors.boreGrey;

    final Color primaryColor =
    widget.selectedMission == "SBM" ? AppColors.successGreen : AppColors.primary;

    return TextFormField(
      controller: widget.controller,
      keyboardType: widget.inputType,
      obscureText: widget.isPassword ? (widget.obscured ?? true) : false,
      focusNode: widget.isPassword ? textFieldFocusNode : null,
      maxLength: widget.maxLength,
      inputFormatters: widget.inputFormatters,
      decoration: InputDecoration(
        counterText: "",
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: effectiveBorderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: effectiveBorderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.secondary, width: 1),
        ),
        hintText: widget.hintText,
        hintStyle: const TextStyle(color: AppColors.hintTextGrey),
        prefixIcon: Icon(widget.icon, color: primaryColor),
        contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
        suffixIcon: widget.isPassword
            ? Padding(
          padding: const EdgeInsets.fromLTRB(0, 0, 4, 0),
          child: GestureDetector(
            onTap: widget.toggleObscured,
            child: Icon(
              (widget.obscured ?? true)
                  ? Icons.visibility_off_rounded
                  : Icons.visibility_rounded,
              size: 24,
              color: AppColors.iconGrey,
            ),
          ),
        )
            : null,
      ),
      validator: widget.validator,
    );
  }
}