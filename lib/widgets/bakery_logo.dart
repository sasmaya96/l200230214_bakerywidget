import 'package:flutter/material.dart';

/// Widget 3: Container dengan BoxDecoration (borderRadius + shadow)
class BakeryLogo extends StatelessWidget {
  const BakeryLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 24),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFFE8C98A),
          borderRadius: BorderRadius.circular(80),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFB5813C).withOpacity(0.4),
              blurRadius: 20,
              spreadRadius: 2,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: const Icon(
          Icons.bakery_dining,
          size: 60,
          color: Color(0xFF6B3A1F),
        ),
      ),
    );
  }
}