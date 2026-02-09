import 'package:flutter/material.dart';
import '../apiservices/models/osm_places.dart';
import '../apiservices/osm_service.dart';
import '../services/location_permission_handler.dart';
import 'google_map_screen.dart';

class SearchLocation extends StatefulWidget {
  const SearchLocation({super.key});

  @override
  State<SearchLocation> createState() => _SearchLocationState();
}

class _SearchLocationState extends State<SearchLocation> {
  final TextEditingController _searchController = TextEditingController();
  List<OsmPlace> places = [];
  bool isLoading = false;

  void searchPlace(String query) async {
    if (query.isEmpty) {
      setState(() {
        places = [];
      });
      return;
    }

    setState(() {
      isLoading = true;
    });

    final result = await OsmService.searchPlace(query);

    setState(() {
      places = result;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Search Location"),
        backgroundColor: Colors.grey.shade400,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            // 🔍 Search Bar
            TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                hintText: "Search place...",
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: searchPlace,
            ),

            const SizedBox(height: 10),

            // 🔄 Loading Indicator
            if (isLoading)
              const CircularProgressIndicator(),

            // 📍 Search Results
            Expanded(
              child: ListView.builder(
                itemCount: places.length,
                itemBuilder: (context, index) {
                  final place = places[index];

                  return ListTile(
                    leading: const Icon(Icons.location_on),
                    title: Text(
                      place.displayName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    onTap: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => GoogleMapScreen(
                            lat: place.lat,
                            lng: place.lon,
                          ),
                        ),
                      );

                      if (result != null) {
                        Navigator.pop(context, result);
                      }
                    },

                  );

                },
              ),
            ),

            // 📡 Current Location Button
            if (_searchController.text.isEmpty)
              ElevatedButton.icon(
                onPressed: () async {
                  final pos = await determinePosition();

                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => GoogleMapScreen(
                        lat: pos.latitude,
                        lng: pos.longitude,
                      ),
                    ),
                  );

                  if (result != null) {
                    Navigator.pop(context, result);
                  }
                },
                icon: const Icon(Icons.my_location),
                label: const Text("Use Current Location"),
              ),
          ],
        ),
      ),
    );
  }
}
