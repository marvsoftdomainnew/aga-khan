import 'package:flutter/material.dart';
import '../Constants/app_colors.dart';

class InvoiceFilterButtons extends StatelessWidget {
  final Function(String) onFilterSelected;
  final String selectedFilter;

  const InvoiceFilterButtons({
    super.key,
    required this.onFilterSelected,
    required this.selectedFilter,
  });

  @override
  Widget build(BuildContext context) {
    final buttonStyle = (String type) {
      final isSelected = selectedFilter == type;
      Color bgColor;
      Color textColor;
      Color borderColor;

      switch (type) {
        case 'Pending':
          bgColor = isSelected ? Colors.orange : Colors.grey.shade100;
          textColor = isSelected ? AppColors.white : Colors.grey.shade700;
          borderColor = isSelected ? Colors.transparent : Colors.grey.shade400;
          break;
        case 'Paid':
          bgColor = isSelected ? Colors.green : Colors.grey.shade100;
          textColor = isSelected ? AppColors.white : Colors.grey.shade700;
          borderColor = isSelected ? Colors.transparent : Colors.grey.shade400;
          break;
        case 'Overdue':
          bgColor = isSelected ? Colors.red : Colors.grey.shade100;
          textColor = isSelected ? AppColors.white : Colors.grey.shade700;
          borderColor = isSelected ? Colors.transparent : Colors.grey.shade400;
          break;
        default:
          bgColor = Colors.grey.shade100;
          textColor = Colors.grey.shade700;
          borderColor = Colors.grey.shade400;
      }

      return ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        foregroundColor: textColor,
        elevation: isSelected ? 4 : 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(80),
          side: BorderSide(color: borderColor), // Add border
        ),
        minimumSize: const Size(80, 36),
        padding: const EdgeInsets.symmetric(horizontal: 16),
      );
    };

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 18),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: ElevatedButton(
              onPressed: () => onFilterSelected("Pending"),
              style: buttonStyle("Pending"),
              child: const Text("Pending", textAlign: TextAlign.center),
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: ElevatedButton(
              onPressed: () => onFilterSelected("Paid"),
              style: buttonStyle("Paid"),
              child: const Text("Paid", textAlign: TextAlign.center),
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: ElevatedButton(
              onPressed: () => onFilterSelected("Overdue"),
              style: buttonStyle("Overdue"),
              child: const Text("Overdue", textAlign: TextAlign.center),
            ),
          ),
        ],
      ),
    );
  }
}
