import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ExploreButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const ExploreButton({super.key, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final double k = MediaQuery.of(context).size.width / 375;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 60 * k,
        padding: EdgeInsets.symmetric(horizontal: 28 * k),
        decoration: BoxDecoration(
          color: const Color(0xFFEE403D),
          borderRadius: BorderRadius.circular(30 * k),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: GoogleFonts.spaceGrotesk(
                fontSize: 16 * k,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Icon(Icons.arrow_forward, color: Colors.white, size: 20 * k),
          ],
        ),
      ),
    );
  }
}
