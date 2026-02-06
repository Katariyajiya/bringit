import 'dart:convert';
import 'package:http/http.dart' as http;

class OsmService {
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
