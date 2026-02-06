import 'package:bringit/apiservices/api_services.dart';
import 'package:bringit/apiservices/models/place_from_coordinates.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../apiservices/osm_service.dart';

class GoogleMapScreen extends StatefulWidget {
  const GoogleMapScreen({super.key});

  @override
  State<GoogleMapScreen> createState() => _GoogleMapScreenState();
}

class _GoogleMapScreenState extends State<GoogleMapScreen> {
  double defaultlat = 37.43296265331129;
  double defaultlng = -122.08832357078792;
  PlaceFromCoordinates placeFromCoordinates = PlaceFromCoordinates();

  String currentAddress = "Fetching address...";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey,
        title: Center(child:Text("Current Location")
        ),
      ),
      body: Stack(
        children: [
          GoogleMap(
            mapType: MapType.normal,
            initialCameraPosition: CameraPosition(
              target: LatLng(defaultlat, defaultlng)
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
        color: Colors.grey.shade400,
        padding: EdgeInsets.only(top: 20,bottom: 30,left: 20,right: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.location_on),
            Expanded(
              child: Text(currentAddress,
                style: TextStyle(fontSize: 18),
              ),
            )
          ],
        ),
      ),
    );
  }
}

