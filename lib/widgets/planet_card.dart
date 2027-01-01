import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PlanetCard extends StatelessWidget {
  final String name;
  final String image;
  final double imageSize;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  const PlanetCard({
    super.key,
    required this.name,
    required this.image,
    required this.imageSize,
    required this.onPrevious,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    final double k = MediaQuery.of(context).size.width / 375;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          image,
          width: imageSize * k,
          height: imageSize * k,
          fit: BoxFit.contain,
        ),
        SizedBox(height: 60 * k),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16 * k),
          child: SizedBox(
            height: 43 * k,
            child: Row(
              children: [
                _ArrowButton(icon: Icons.arrow_back, onTap: onPrevious),
                Expanded(
                  child: Center(
                    child: Text(
                      name,
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 22 * k,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                _ArrowButton(icon: Icons.arrow_forward, onTap: onNext),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ArrowButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _ArrowButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final double k = MediaQuery.of(context).size.width / 375;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 43 * k,
        height: 43 * k,
        decoration: const BoxDecoration(
          color: Color(0xFFEE403D),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 20 * k),
      ),
    );
  }
}
