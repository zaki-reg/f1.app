import 'package:f1_app/data/models/driver.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class DriverCardTest extends StatelessWidget {
  final Driver driver;
  const DriverCardTest({super.key, required this.driver});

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

  // Helper to format name: "Max VERSTAPPEN" -> "Max\nVERSTAPPEN"
  String _formatDriverName(String fullName) {
    int lastSpace = fullName.lastIndexOf(' ');
    if (lastSpace != -1) {
      return '${fullName.substring(0, lastSpace)}\n${fullName.substring(lastSpace + 1)}';
    }
    return fullName;
  }

  Color _hexToColor(String hexCode) {
    if (hexCode.isEmpty) return Colors.grey;
    try {
      hexCode = hexCode.replaceAll('#', '');
      return Color(int.parse('FF$hexCode', radix: 16));
    } catch (e) {
      return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color.fromARGB(255, 17, 17, 17),
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          // IMAGE SECTION
          Expanded(
            flex: 4,
            child: Container(
              height: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerRight,
                  end: Alignment.centerLeft,
                  colors: [
                    Colors.black,
                    _hexToColor(driver.teamColour),
                  ],
                ),
              ),
              child: driver.headshotUrl.isNotEmpty
                  ? Image.network(
                      driver.highResHeadshotUrl,
                      fit: BoxFit.cover,
                      alignment:
                          Alignment.topCenter, // Keeps head visible if cropped
                      errorBuilder: (context, error, stackTrace) => const Icon(
                          Icons.person,
                          color: Colors.white24,
                          size: 40),
                    )
                  : const Icon(Icons.person, color: Colors.white24, size: 40),
            ),
          ),

          // INFO SECTION
          Expanded(
            flex: 6,
            child: Column(
              children: [
                Expanded(
                  flex: 5,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(10, 10, 10, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        // Country Row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            driver.countryCode.isNotEmpty
                                ? SvgPicture.asset(
                                    'assets/vectors/countries/${driver.countryCode.toUpperCase()}.svg',
                                    width: 25,
                                    placeholderBuilder: (_) =>
                                        const SizedBox(width: 25),
                                  )
                                : const SizedBox(width: 25),
                            Text(
                              driver.nameAcronym,
                              style: const TextStyle(
                                fontFamily: 'FugazOne',
                                fontSize: 18,
                                color: Color.fromARGB(100, 255, 255, 255),
                              ),
                            ),
                          ],
                        ),

                        // Name Section - Uses Flexible to push against the team logo bottom
                        Expanded(
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerRight,
                              child: Text(
                                _formatDriverName(driver.fullName),
                                textAlign: TextAlign.end,
                                maxLines: 2,
                                style: const TextStyle(
                                  fontFamily: 'FugazOne',
                                  fontSize: 42, // Increased size
                                  color: Colors.white,
                                  height:
                                      0.9, // Tighter line height for better stacking
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Team Logo Section
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10.0, vertical: 4.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Image.asset(
                          _getTeamLogoPath(driver.teamName),
                          width: 45,
                          errorBuilder: (context, error, stackTrace) =>
                              const SizedBox(),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Team Color Strip
          Container(
            width: 8,
            color: _hexToColor(driver.teamColour),
          ),
        ],
      ),
    );
  }
}
