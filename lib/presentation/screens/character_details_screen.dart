import 'package:f1_app/data/models/driver.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CharacterDetailsScreen extends StatelessWidget {
  final Driver driver;

  const CharacterDetailsScreen({super.key, required this.driver});

  // Helper to parse hex colors from API (e.g., "3671C6")
  Color _hexToColor(String hexCode) {
    if (hexCode.isEmpty) return Colors.grey;
    try {
      hexCode = hexCode.replaceAll('#', '');
      return Color(int.parse('FF$hexCode', radix: 16));
    } catch (e) {
      return Colors.grey;
    }
  }

  // Helper to map API team names to your existing assets
  String _getTeamLogoPath(String teamName) {
    final Map<String, String> teamMap = {
      'Kick Sauber': 'Alfa Romeo',
      'Sauber': 'Alfa Romeo',
      'Racing Bulls': 'AlphaTauri',
      'RB': 'AlphaTauri',
      'Alpine F1 Team': 'Alpine',
      'Haas F1 Team': 'Haas F1 Team',
      'MoneyGram Haas F1 Team': 'Haas F1 Team',
    };
    final String filename = teamMap[teamName] ?? teamName;
    return 'assets/images/logos/$filename.png';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 11, 11, 11),
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeaderInfo(),
                  const SizedBox(height: 30),
                  _buildTeamSection(),
                  const SizedBox(height: 30),
                  _buildStatsGrid(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar() {
    final teamColor = _hexToColor(driver.teamColour);

    return SliverAppBar(
      expandedHeight: 450.0, // Increased slightly for better visual
      pinned: true,
      backgroundColor: Colors.black, // Collapsed color
      iconTheme: const IconThemeData(color: Colors.white),
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            // 1. Background Gradient (Team Color -> Black)
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    teamColor, // Start with Team Color
                    Colors.black, // Fade to Black
                  ],
                ),
              ),
            ),

            // 2. High Res Driver Image
            Hero(
              tag: 'driver_headshot_${driver.fullName}',
              child: Image.network(
                driver.highResHeadshotUrl,
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
                errorBuilder: (context, error, stackTrace) =>
                    Image.network(driver.headshotUrl, fit: BoxFit.cover),
              ),
            ),

            // 3. Gradient Overlay (Transparent -> Black) for text readability
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.5),
                    const Color.fromARGB(255, 11, 11, 11),
                  ],
                  stops: const [0.5, 0.8, 1.0],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            // Added check for empty country code to prevent crash
            if (driver.countryCode.isNotEmpty)
              SvgPicture.asset(
                'assets/vectors/countries/${driver.countryCode.toUpperCase()}.svg',
                width: 40,
                placeholderBuilder: (_) => const SizedBox(width: 40),
              ),
            const SizedBox(width: 15),
            Text(
              driver.nameAcronym,
              style: const TextStyle(
                fontFamily: 'FugazOne',
                fontSize: 30,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          driver.fullName.toUpperCase(),
          style: const TextStyle(
            fontFamily: 'FugazOne',
            fontSize: 48,
            color: Colors.white,
            height: 0.9,
          ),
        ),
      ],
    );
  }

  Widget _buildTeamSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 25, 25, 25),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            // Added Expanded to prevent text overflow
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "TEAM",
                  style: TextStyle(
                      color: Colors.grey, fontSize: 12, letterSpacing: 1.5),
                ),
                const SizedBox(height: 5),
                Text(
                  driver.teamName.replaceAll('_', ' ').toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontFamily: 'FugazOne',
                    fontSize: 20,
                  ),
                  overflow: TextOverflow.ellipsis, // Handle long team names
                ),
              ],
            ),
          ),
          // Use the helper for safe asset loading
          Image.asset(
            _getTeamLogoPath(driver.teamName),
            width: 60,
            errorBuilder: (context, error, stackTrace) =>
                const SizedBox(width: 60),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 15,
      crossAxisSpacing: 15,
      childAspectRatio: 1.5,
      children: [
        _buildStatCard("POINTS", "180"),
        _buildStatCard("PODIUMS", "5"),
        _buildStatCard("GPs ENTERED", "120"),
        _buildStatCard("WORLD TITLES", "0"),
      ],
    );
  }

  Widget _buildStatCard(String label, String value) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 25, 25, 25),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontFamily: 'FugazOne',
              fontSize: 32,
              color: Colors.white,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
