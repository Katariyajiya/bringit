import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';

class SetLocation extends StatefulWidget {
  final double lat,lng;
  const SetLocation({super.key, required this.lat, required this.lng});

  @override
  State<SetLocation> createState() => _SetLocationState();
}

class _SetLocationState extends State<SetLocation> {

  Location _locationController = new Location();

  final Completer<GoogleMapController> _mapController = Completer<GoogleMapController>();



  static const LatLng _initial= LatLng(22.2532,76.0408);
  static const LatLng _final= LatLng(22.72, 75.86);
  LatLng? _currentP = null;

  @override
  void initState() {
    super.initState();
    getLocationUpdates();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _currentP == null
          ? Center(child: Text("Loading..."),)
          :GoogleMap(
          onMapCreated: ((GoogleMapController controller)=>_mapController.complete(controller)),
          initialCameraPosition: CameraPosition(target: _initial,
          zoom: 18,
          ),
      markers: {
        Marker(
            markerId: MarkerId("_currentLocation"),
            position: _currentP!,
            draggable: true,
            onDragEnd: (value){}
        ),
            Marker(
              markerId: MarkerId("_sourceLocation"),
              position: _initial,
              draggable: true,
              onDragEnd: (value){}
            ),
        Marker(
            markerId: MarkerId("_destinationLocation"),
            position: _final,
            draggable: true,
            onDragEnd: (value){}
        )
      },
      ),
    );
  }

  Future<void> _cameraToPosition(LatLng pos) async{
    final GoogleMapController controller = await _mapController.future;
    CameraPosition _newCameraPosition = CameraPosition(target: pos,zoom: 13);
  }

  Future<void> getLocationUpdates() async{
    bool _serviceEnabled;
    PermissionStatus _permissionGranted;

    _serviceEnabled = await _locationController.serviceEnabled();
    if(_serviceEnabled){
      _serviceEnabled = await _locationController.requestService();
    }else{
      return;
    }

    _permissionGranted = await _locationController.hasPermission();
    if(_permissionGranted==PermissionStatus.denied){
      _permissionGranted = await _locationController.requestPermission();
      if(_permissionGranted != PermissionStatus.granted){
        return;
      }
    }
    _locationController.onLocationChanged.listen((LocationData currentLocation){
      if(currentLocation.latitude!= null && currentLocation.longitude !=null){
        setState(() {
            _currentP = LatLng(currentLocation.latitude!, currentLocation.longitude!);
        });

        _cameraToPosition(_currentP!);
      }
    });
  }
}
