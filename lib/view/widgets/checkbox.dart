import 'package:flutter/material.dart';

class CustomCheckboxRow extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;
  // Store these as fields so they can be accessed in build()
  final Color activeColor;
  final OutlinedBorder shape;

  const CustomCheckboxRow({
    super.key,
    required this.value,
    required this.onChanged,
    this.activeColor = const Color(0xFF0056D2),
    this.shape = const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(5)),
    ),
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min, // Prevents row from taking full width
      children: [
        // Using the standard Flutter Checkbox here
        Checkbox(
          value: value,
          activeColor: activeColor,
          shape: shape,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
