import 'package:country_flags/country_flags.dart'; // Import the package
import 'package:f1_app/data/models/driver.dart';
import 'package:flutter/material.dart';

class DriverCardTest extends StatelessWidget {
  final Driver driver;
  const DriverCardTest({super.key, required this.driver});

  // NEW: Helper to convert F1 codes to ISO 3166-1 Alpha-3 codes
  String _getIsoCountryCode(String f1Code) {
    if (f1Code.isEmpty) return '';
    final code = f1Code.toUpperCase().trim();

    const Map<String, String> f1ToIso = {
      'NED': 'NLD', // Max Verstappen
      'GER': 'DEU', // Nico Hulkenberg
      'DEN': 'DNK', // Kevin Magnussen
      'MON': 'MCO', // Charles Leclerc
      'UAE': 'ARE',
      'KSA': 'SAU',
      'UK': 'GBR', // Just in case
    };

    return f1ToIso[code] ?? code;
  }

  // ... (keep _getTeamLogoPath and _formatDriverName and _hexToColor as they were) ...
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
                      alignment: Alignment.topCenter,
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
                                ? CountryFlag.fromCountryCode(
                                    _getIsoCountryCode(driver.countryCode),
                                    theme: ImageTheme(
                                      height: 20,
                                      width: 30,
                                    ),
                                  )
                                : const SizedBox(width: 30),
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

                        // Name Section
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
                                  fontSize: 42,
                                  color: Colors.white,
                                  height: 0.9,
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
