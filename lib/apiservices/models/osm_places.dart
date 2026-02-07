class OsmPlace {
  final String displayName;
  final double lat;
  final double lon;

  OsmPlace({
    required this.displayName,
    required this.lat,
    required this.lon,
  });

  factory OsmPlace.fromJson(Map<String, dynamic> json) {
    return OsmPlace(
      displayName: json['display_name'],
      lat: double.parse(json['lat']),
      lon: double.parse(json['lon']),
    );
  }
}
