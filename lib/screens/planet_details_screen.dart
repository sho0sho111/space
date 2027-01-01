import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PlanetDetailsScreen extends StatelessWidget {
  final String name;
  final String subtitle;
  final String image;
  final String about;

  const PlanetDetailsScreen({
    super.key,
    required this.name,
    required this.subtitle,
    required this.image,
    required this.about,
  });

  @override
  Widget build(BuildContext context) {
    final double k = MediaQuery.of(context).size.width / 375;

    return Scaffold(
      backgroundColor: const Color(0xFF0E0E0E),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 140 * k,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: ShaderMask(
                      shaderCallback: (Rect rect) => const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.white, Colors.transparent],
                        stops: [0.35, 1.0],
                      ).createShader(rect),
                      blendMode: BlendMode.dstIn,
                      child: Image.asset(
                        'assets/images/header.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 33 * k,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Text(
                        name,
                        style: GoogleFonts.spaceGrotesk(
                          fontSize: 22 * k,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 110 * k,
                    left: 20 * k,
                    right: 20 * k,
                    child: Text(
                      subtitle,
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 22 * k,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 22 * k,
                    left: 16 * k,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 43 * k,
                        height: 43 * k,
                        decoration: const BoxDecoration(
                          color: Color(0xFFEE403D),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                          size: 20 * k,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 31 * k),
            Center(
              child: Image.asset(
                image,
                width: 307 * k,
                height: 307 * k,
                fit: BoxFit.contain,
              ),
            ),
            SizedBox(height: 63 * k),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 19 * k),
              child: Text(
                'About',
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 24 * k,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(height: 12 * k),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 19 * k),
              child: Text(
                about,
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 16 * k,
                  height: 1.375,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(height: 24 * k),
          ],
        ),
      ),
    );
  }
}
