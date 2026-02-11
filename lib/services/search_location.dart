import 'package:flutter/material.dart';
import '../apiservices/models/osm_places.dart';
import '../apiservices/osm_service.dart';
import '../helper/backButton.dart';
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
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        // leading: Padding(
        //   padding: EdgeInsets.only(top: 5,left: 20),
        //   child: Align(
        //       alignment: Alignment.topLeft,
        //       child: Backbutton()),
        // ),
        title: Align(
          alignment: Alignment.topLeft,
          child: Text(
            "BringIt",
            style: TextStyle(
                color:Colors.black,
                fontFamily: 'Poppins',
                fontSize: 30,
                fontWeight: FontWeight.w800

            ),
          ),
        ),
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
                iconColor: Colors.black54,
               // focusedBorder: Ou
              ),
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontFamily: 'Poppins',
                fontSize: 16
              ),

              onChanged: searchPlace,
            ),

            const SizedBox(height: 10),

            // 🔄 Loading Indicator
            if (isLoading)
              const CircularProgressIndicator(color: Colors.black54,),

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
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(170, 50),
                  backgroundColor: Colors.grey.shade200,   // button background
                  foregroundColor: Colors.black,    // text/icon color
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),

                ),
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
                icon: const Icon(Icons.my_location,size: 20,color: Colors.blue,),
                label: const Text("Use Current Location",
                  style: TextStyle(
                      color:Colors.black,
                      fontFamily: 'Poppins',
                      fontSize: 15,
                      fontWeight: FontWeight.w600

                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
