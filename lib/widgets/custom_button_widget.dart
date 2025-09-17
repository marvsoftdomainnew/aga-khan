import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class CustomButtonWidget extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final double? width;
  final double? height;
  final Color? backgroundColor;
  final Color? labelColor;
  final double? fontSize;
  final double? borderRadius;
  final bool isLoading;
  final bool isDisabled;
  final String? selectedMission;

  const CustomButtonWidget({
    Key? key,
    required this.label,
    required this.onPressed,
    this.width,
    this.height,
    this.backgroundColor,
    this.labelColor,
    this.fontSize,
    this.borderRadius,
    this.isLoading = false,
    this.isDisabled = false,
    this.selectedMission,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final Color primaryColor =
    selectedMission == "SBM" ? AppColors.successGreen : AppColors.primary;

    final effectiveBackgroundColor =
    (isDisabled && !isLoading) ? AppColors.lighterGrey : (backgroundColor ?? primaryColor);

    final effectiveTextColor =
    (isDisabled && !isLoading) ? AppColors.darkGrey : (labelColor ?? AppColors.white);

    return SizedBox(
      height: height ?? mediaQuery.size.height * 0.06,
      width: width ?? double.infinity,
      child: ElevatedButton(
        onPressed: (isLoading || isDisabled) ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: effectiveBackgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 8),
          ),
        ),
        child: Center(
          child: isLoading
              ? const SizedBox(
            height: 28,
            width: 28,
            child: CircularProgressIndicator(
              color: AppColors.white,
              strokeWidth: 2.5,
            ),
          )
              : Text(
            label,
            style: TextStyle(
              fontSize: fontSize ?? mediaQuery.size.width * 0.05,
              fontWeight: FontWeight.w600,
              color: effectiveTextColor,
            ),
          ),
        ),
      ),
    );
  }
}
