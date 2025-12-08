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
    return Driver(
      meetingKey: json['meeting_key'] ?? 0,
      sessionKey: json['session_key'] ?? 0,
      driverNumber: json['driver_number'] ?? 0,
      broadcastName: json['broadcast_name'] ?? '',
      fullName: json['full_name'] ?? 'Unknown Driver',
      nameAcronym: json['name_acronym'] ?? '',
      teamName: json['team_name'] ?? 'Unknown Team',
      teamColour: json['team_colour'] ?? '808080',
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      headshotUrl: json['headshot_url'] ?? '',
      countryCode: json['country_code'] ?? '',
    );
  }

  // NEW: Getter for High Resolution Image
  // Converts: ".../maxver01.png.transform/1col/image.png"
  // To:       ".../maxver01.png"
  String get highResHeadshotUrl {
    if (headshotUrl.isEmpty) return '';
    return headshotUrl.split('.transform').first;
  }
}
