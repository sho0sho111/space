import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/explore_button.dart';
import 'home_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double k = MediaQuery.of(context).size.width / 375;

    return Scaffold(
      backgroundColor: const Color(0xFF0E0E0E),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/login_bg.png',
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            left: 18 * k,
            top: 330 * k,
            child: Text(
              'Explore\nThe\nUniverse',
              style: GoogleFonts.spaceGrotesk(
                fontSize: 50 * k,
                height: 1.25,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          Positioned(
            left: 16 * k,
            right: 16 * k,
            bottom: 22 * k,
            child: ExploreButton(
              label: 'Explore',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const HomeScreen()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
