import 'package:bringit/apiservices/api_services.dart';
import 'package:bringit/apiservices/models/place_from_coordinates.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../apiservices/osm_service.dart';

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
        backgroundColor: Colors.grey,
        title: Center(child:Text("Current Location")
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
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.pop(context, {
            'lat': defaultlat,
            'lng': defaultlng,
          });
        },
        label: const Text("Save Location"),
        icon: const Icon(Icons.check),
      ),
    );
  }
}

