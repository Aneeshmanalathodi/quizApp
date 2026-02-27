


import 'package:flutter/material.dart';

class DifficultyButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const DifficultyButton({
    super.key,
    required this.title,
    required this.onTap,
  });

  double _getFontSize(double width) {
    if (width < 360) return 14;        // Small phones
    if (width < 600) return 16;        // Normal phones
    if (width < 1024) return 18;       // Tablets
    return 20;                         // Desktop
  }

  double _getHeight(double width) {
    if (width < 600) return 48;        // Mobile
    if (width < 1024) return 55;       // Tablet
    return 60;                         // Desktop
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return SizedBox(
      width: double.infinity,
      height: _getHeight(width),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        onPressed: onTap,
        child: Text(
          title,
          style: TextStyle(
            fontSize: _getFontSize(width),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}