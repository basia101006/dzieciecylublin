import 'package:flutter/material.dart';

class SunSmilesWidget extends StatelessWidget {
  final VoidCallback? onTap;

  const SunSmilesWidget({
    super.key,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: const BoxDecoration(
          color: Color(0xFFFFB6C1),
          shape: BoxShape.circle,
        ),
        child: const Center(
          child: Icon(
            Icons.sentiment_satisfied_alt,
            size: 20,
            color: Color(0xFF5D4037),
          ),
        ),
      ),
    );
  }
}