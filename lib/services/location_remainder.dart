import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:geolocator/geolocator.dart';
import 'package:awesome_notifications/awesome_notifications.dart';

class LocationReminderListener {
  static StreamSubscription<Position>? _positionStream;

  static void start() async {
    LocationPermission permission = await Geolocator.requestPermission();

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      return;
    }

    _positionStream = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 20, // update every 20 meters
      ),
    ).listen((Position position) async {
      await _checkReminders(position);
    });
  }

  static Future<void> _checkReminders(Position position) async
  {

    print("Location update received: ${position.latitude}, ${position.longitude}");

    QuerySnapshot snapshot = await FirebaseFirestore.instance
        .collection('remainder')
        .where('active', isEqualTo: true)
        .where('triggered', isEqualTo: false)
        .get();

    print("Documents found: ${snapshot.docs.length}");

    for (var doc in snapshot.docs) {
      var data = doc.data() as Map<String, dynamic>;

      GeoPoint location = data['location'];
      double targetLat = location.latitude;
      double targetLng = location.longitude;

      DateTime notifyAfter =
      (data['notify_after'] as Timestamp).toDate();

      print("Checking reminder: ${data['title']}");

      double distance = Geolocator.distanceBetween(
        position.latitude,
        position.longitude,
        targetLat,
        targetLng,
      );

      print("Distance: $distance");

      if (DateTime.now().isBefore(notifyAfter)) {
        print("Time condition not met yet");
        continue;
      }

      if (distance <= 100) {
        print("Inside radius. Triggering notification.");

        await _triggerNotification(data['title']);

        await doc.reference.update({
          'triggered': true,
        });
      }
    }

  }


  static Future<void> _triggerNotification(String title) async {
    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
        channelKey: 'basic_channel',
        title: "Location Reminder",
        body: title,
      ),
    );
  }

  static void stop() {
    _positionStream?.cancel();
  }
}
