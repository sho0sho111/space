import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/explore_button.dart';
import '../widgets/planet_card.dart';
import 'planet_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  final List<Map<String, String>> _planets = const [
    {
      'name': 'Earth',
      'subtitle': 'Earth: Our Blue Marble',
      'image': 'assets/images/earth.png',
      'about':
          'Earth is the only known planet in the universe that supports life. '
              'Its unique combination of factors, including liquid water, a '
              'breathable atmosphere, and a suitable distance from the Sun, has '
              'created the ideal conditions for the development of complex '
              'organisms. Earth\'s magnetic field protects it from harmful solar '
              'radiation, and its atmosphere helps to regulate temperature and '
              'weather patterns.',
    },
    {
      'name': 'Mercury',
      'subtitle': 'Mercury: The Swift Planet',
      'image': 'assets/images/mercury.png',
      'about':
          'Mercury is the smallest planet in our solar system and the closest '
              'to the Sun. Its surface is covered with craters, much like our '
              'Moon, and it has almost no atmosphere to hold heat, so days are '
              'extremely hot and nights are extremely cold. Mercury has no moons '
              'and no rings.',
    },
  ];

  void _next() {
    setState(() {
      _index = (_index + 1) % _planets.length;
    });
  }

  void _previous() {
    setState(() {
      _index = (_index - 1 + _planets.length) % _planets.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final double k = MediaQuery.of(context).size.width / 375;
    final Map<String, String> planet = _planets[_index];

    return Scaffold(
      backgroundColor: const Color(0xFF0E0E0E),
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Image.asset(
              'assets/images/header.png',
              height: 192 * k,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: 30 * k,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                'Explore',
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 28 * k,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          Positioned(
            top: 174 * k,
            left: 21 * k,
            right: 21 * k,
            child: Text(
              'Which planet\nwould you like to explore?',
              style: GoogleFonts.spaceGrotesk(
                fontSize: 22 * k,
                height: 1.6,
                color: Colors.white,
              ),
            ),
          ),
          Positioned(
            top: 279 * k,
            left: 0,
            right: 0,
            child: PlanetCard(
              name: planet['name']!,
              image: planet['image']!,
              imageSize: 300,
              onPrevious: _previous,
              onNext: _next,
            ),
          ),
          Positioned(
            left: 16 * k,
            right: 16 * k,
            bottom: 22 * k,
            child: ExploreButton(
              label: 'Explore ${planet['name']}',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PlanetDetailsScreen(
                      name: planet['name']!,
                      subtitle: planet['subtitle']!,
                      image: planet['image']!,
                      about: planet['about']!,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
