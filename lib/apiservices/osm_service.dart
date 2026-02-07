import 'dart:convert';
import 'package:http/http.dart' as http;

import 'models/osm_places.dart';

class OsmService {

  static Future<List<OsmPlace>> searchPlace(String query) async {
    final url = Uri.parse(
      'https://nominatim.openstreetmap.org/search'
          '?q=$query&format=json&addressdetails=1',
    );

    final response = await http.get(
      url,
      headers: {
        'User-Agent': 'bringit-learning-app',
      },
    );

    final List data = json.decode(response.body);
    return data.map((e) => OsmPlace.fromJson(e)).toList();
  }

  static Future<String> reverseGeocode(
      double lat, double lon) async {
    final url = Uri.parse(
      'https://nominatim.openstreetmap.org/reverse'
          '?lat=$lat&lon=$lon&format=json',
    );

    final response = await http.get(
      url,
      headers: {
        'User-Agent': 'bringit-learning-app',
      },
    );

    final data = json.decode(response.body);
    return data['display_name'] ?? 'Address not found';
  }
  static Future<String> getAddressFromLatLng(
      double lat, double lng) async {

    final url = Uri.parse(
      'https://nominatim.openstreetmap.org/reverse'
          '?format=json'
          '&lat=$lat'
          '&lon=$lng',
    );

    final response = await http.get(
      url,
      headers: {
        // VERY IMPORTANT (Nominatim requires this)
        'User-Agent': 'I am Jiya i am making bringit a small resume project',
      },
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      return data['display_name'] ?? 'Address not found';
    } else {
      return 'Failed to fetch address';
    }
  }
}
