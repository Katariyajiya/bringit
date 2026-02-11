import 'package:bringit/apiservices/api_services.dart';
import 'package:bringit/apiservices/models/place_from_coordinates.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../apiservices/osm_service.dart';
import '../helper/backButton.dart';

class GoogleMapScreen extends StatefulWidget {
  final lat,lng;
  const GoogleMapScreen({super.key, required this.lat, required this.lng});

  @override
  State<GoogleMapScreen> createState() => _GoogleMapScreenState();
}

class _GoogleMapScreenState extends State<GoogleMapScreen> {
  double defaultlat = 0.0;
  double defaultlng = 0.0;
  PlaceFromCoordinates placeFromCoordinates = PlaceFromCoordinates();

  String currentAddress = "Fetching address...";

  void getAddress() async {
    try {
      final value = await ApiServices()
          .placeFromCoordinates(widget.lat, widget.lng);

      if (value.results != null && value.results!.isNotEmpty) {
        final firstResult = value.results!.first;

        setState(() {
          placeFromCoordinates = value;
          currentAddress =
              firstResult.formattedAddress ?? "Address not available";
        });

        print("Current Address: $currentAddress");
      } else {
        setState(() {
          currentAddress = "Address not found";
        });
      }
    } catch (e) {
      setState(() {
        currentAddress = "Failed to fetch address";
      });
    }
  }


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    defaultlat = widget.lat;
    defaultlng = widget.lng;
    getAddress();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        leading: Padding(
          padding: EdgeInsets.only(top: 5,left: 20),
          child: Align(
              alignment: Alignment.topLeft,
              child: Backbutton()),
        ),
        title: Align(
          alignment: Alignment.topRight,
          child: Text(
            "BringIt",
            style: TextStyle(
                color:Colors.black,
                fontFamily: 'Poppins',
                fontSize: 22,
                fontWeight: FontWeight.w800

            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          GoogleMap(
            mapType: MapType.normal,
            initialCameraPosition: CameraPosition(
              target: LatLng(defaultlat, defaultlng),
              zoom: 20
          ),
            onCameraIdle: () async {
              setState(() {
                currentAddress = "Fetching address...";
              });

              final address = await OsmService
                  .getAddressFromLatLng(defaultlat, defaultlng);

              setState(() {
                currentAddress = address;
              });
            },

            onCameraMove: (CameraPosition position){
            print("defaultlat : ${position.target.latitude} || defaultlng: ${position.target.longitude}");
              setState(() {
                defaultlat = position.target.latitude;
                defaultlng = position.target.longitude;
              });
            },
          ),
          Center(
            child: Icon(Icons.location_on,color: Colors.red.shade400,size: 40,),
          )
        ],
      ),
      bottomSheet: Container(
        //color: Colors.grey.shade50,
        padding: EdgeInsets.only(top: 20,bottom: 30,left: 20,right: 20),
        height: 160,
        decoration: BoxDecoration(
            color: Colors.grey.shade50,
          border: Border.all(color: Colors.black26),
            borderRadius: BorderRadius.only(topRight: Radius.circular(12),topLeft: Radius.circular(12)),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.my_location,color: Colors.blue.shade600, size: 20,),
                SizedBox(width: 10,),
                Expanded(
                  child: Text(currentAddress,softWrap: true,maxLines: 2,
                    style: TextStyle(
                        color: Colors.black,
                        fontFamily: 'Poppins',
                        fontSize: 16,
                        fontWeight: FontWeight.w500
                    ),
                  ),
                )
              ],
            ),
            SizedBox(height: 15,),
            FloatingActionButton.extended(
              onPressed: () {
                Navigator.pop(context, {
                  'lat': defaultlat,
                  'lng': defaultlng,
                });
              },
              label: const Text("Save Location",
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Poppins',
                    fontSize: 15,
                    fontWeight: FontWeight.w500
                ),
              ),
              // foregroundColor: Colors.black,
              backgroundColor: Colors.black,
              // icon: const Icon(Icons.check),
            ),
          ],
        ),
      ),
      // floatingActionButton: FloatingActionButton.extended(
      //   onPressed: () {
      //     Navigator.pop(context, {
      //       'lat': defaultlat,
      //       'lng': defaultlng,
      //     });
      //   },
      //   label: const Text("Save Location",
      //     style: TextStyle(
      //       color: Colors.white,
      //       fontFamily: 'Poppins',
      //       fontSize: 15,
      //       fontWeight: FontWeight.w500
      //     ),
      //   ),
      //  // foregroundColor: Colors.black,
      //   backgroundColor: Colors.black,
      //  // icon: const Icon(Icons.check),
      // ),
    );
  }
}

