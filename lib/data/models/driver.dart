class Driver {
  final int meetingKey;
  final int sessionKey;
  final int driverNumber;
  final String broadcastName;
  final String fullName;
  final String nameAcronym;
  final String teamName;
  final String teamColour;
  final String firstName;
  final String lastName;
  final String headshotUrl;
  final String countryCode;

  Driver({
    required this.meetingKey,
    required this.sessionKey,
    required this.driverNumber,
    required this.broadcastName,
    required this.fullName,
    required this.nameAcronym,
    required this.teamName,
    required this.teamColour,
    required this.firstName,
    required this.lastName,
    required this.headshotUrl,
    required this.countryCode,
  });

  factory Driver.fromJson(Map<String, dynamic> json) {
    final int number = json['driver_number'] ?? 0;

    // API returns null for country_code in some sessions, so we fallback to our static map
    String apiCountry = json['country_code'] ?? '';
    if (apiCountry.isEmpty) {
      apiCountry = _getStaticCountryCode(number);
    }

    return Driver(
      meetingKey: json['meeting_key'] ?? 0,
      sessionKey: json['session_key'] ?? 0,
      driverNumber: number,
      broadcastName: json['broadcast_name'] ?? '',
      fullName: json['full_name'] ?? 'Unknown Driver',
      nameAcronym: json['name_acronym'] ?? '',
      teamName: json['team_name'] ?? 'Unknown Team',
      teamColour: json['team_colour'] ?? '808080',
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      headshotUrl: json['headshot_url'] ?? '',
      countryCode: apiCountry,
    );
  }

  // Gets the high-res image by removing the transform parameters
  String get highResHeadshotUrl {
    if (headshotUrl.isEmpty) return '';
    return headshotUrl.split('.transform').first;
  }

  // STATIC BACKUP DATA
  static String _getStaticCountryCode(int driverNumber) {
    // Map based on 2025 Grid
    switch (driverNumber) {
      case 1:
        return 'NED'; // Verstappen
      case 4:
        return 'GBR'; // Norris
      case 5:
        return 'BRA'; // Bortoleto (New!)
      case 6:
        return 'FRA'; // Hadjar (Reserve/New)
      case 10:
        return 'FRA'; // Gasly
      case 11:
        return 'MEX'; // Perez (Check if he keeps 11)
      case 12:
        return 'ITA'; // Antonelli (New!)
      case 14:
        return 'ESP'; // Alonso
      case 16:
        return 'MON'; // Leclerc
      case 18:
        return 'CAN'; // Stroll
      case 22:
        return 'JPN'; // Tsunoda
      case 23:
        return 'THA'; // Albon
      case 24:
        return 'CHN'; // Zhou (If active)
      case 27:
        return 'GER'; // Hulkenberg
      case 30:
        return 'NZL'; // Lawson
      case 31:
        return 'FRA'; // Ocon
      case 43:
        return 'ARG'; // Colapinto
      case 44:
        return 'GBR'; // Hamilton
      case 55:
        return 'ESP'; // Sainz
      case 63:
        return 'GBR'; // Russell
      case 77:
        return 'FIN'; // Bottas (If active)
      case 81:
        return 'AUS'; // Piastri
      case 87:
        return 'GBR'; // Bearman
      default:
        return '';
    }
  }
}
