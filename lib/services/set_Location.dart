import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class SetLocation extends StatefulWidget {
  const SetLocation({super.key});

  @override
  State<SetLocation> createState() => _SetLocationState();
}

class _SetLocationState extends State<SetLocation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GoogleMap(
          initialCameraPosition: CameraPosition(target: LatLng(22.2532,76.0408),
          zoom: 18,
          ),
      markers: {
            Marker(
              markerId: MarkerId("demo"),
              position: LatLng(22.2532,76.0408),
              draggable: true,
              onDragEnd: (value){}
            )
      },
      ),
    );
  }
}
