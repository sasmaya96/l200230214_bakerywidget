import 'package:flutter/material.dart';

/// Widget 4: RichText dengan minimal 3 style berbeda dalam 1 baris
class BakeryTitleRichText extends StatelessWidget {
  const BakeryTitleRichText({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: RichText(
        textAlign: TextAlign.center,
        text: const TextSpan(
          children: [
            // Style 1: italic, coklat tua
            TextSpan(
              text: 'Artisan ',
              style: TextStyle(
                fontSize: 22,
                color: Color(0xFF4A2E0A),
                fontFamily: 'Georgia',
                fontStyle: FontStyle.italic,
              ),
            ),
            // Style 2: bold, amber
            TextSpan(
              text: 'Fresh ',
              style: TextStyle(
                fontSize: 22,
                color: Color(0xFFB5813C),
                fontWeight: FontWeight.bold,
                fontFamily: 'Georgia',
              ),
            ),
            // Style 3: extra bold, underline
            TextSpan(
              text: 'Bakery',
              style: TextStyle(
                fontSize: 22,
                color: Color(0xFF6B3A1F),
                fontFamily: 'Georgia',
                fontWeight: FontWeight.w900,
                decoration: TextDecoration.underline,
                decorationColor: Color(0xFFB5813C),
              ),
            ),
          ],
        ),
      ),
    );
  }
}