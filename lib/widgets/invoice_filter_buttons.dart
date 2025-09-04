import 'package:flutter/material.dart';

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
      Color textColor = Colors.white;

      switch (type) {
        case 'Pending':
          bgColor = isSelected ? Colors.orange : Colors.orange.shade100;
          textColor = isSelected ? Colors.white : Colors.orange.shade800;
          break;
        case 'Paid':
          bgColor = isSelected ? Colors.green : Colors.green.shade100;
          textColor = isSelected ? Colors.white : Colors.green.shade800;
          break;
        case 'Overdue':
          bgColor = isSelected ? Colors.red : Colors.red.shade100;
          textColor = isSelected ? Colors.white : Colors.red.shade800;
          break;
        default:
          bgColor = Colors.grey.shade200;
          textColor = Colors.grey.shade800;
      }

      return ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        foregroundColor: textColor,
        elevation: isSelected ? 4 : 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        minimumSize: const Size(80, 36), // thinner buttons
        padding: const EdgeInsets.symmetric(horizontal: 16),
      );
    };

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: ElevatedButton(
              onPressed: () => onFilterSelected("Pending"),
              style: buttonStyle("Pending"),
              child: const Text(
                "Pending",
                textAlign: TextAlign.center,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: ElevatedButton(
              onPressed: () => onFilterSelected("Paid"),
              style: buttonStyle("Paid"),
              child: const Text(
                "Paid",
                textAlign: TextAlign.center,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: ElevatedButton(
              onPressed: () => onFilterSelected("Overdue"),
              style: buttonStyle("Overdue"),
              child: const Text(
                "Overdue",
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
