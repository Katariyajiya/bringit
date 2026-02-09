import 'package:cloud_firestore/cloud_firestore.dart';

class Remainder {
  final String title;
  final GeoPoint location;
  final Timestamp notify_after;
  final bool active;
  final bool triggered;

  Remainder({
    required this.title,
    required this.location,
    required this.notify_after,
    required this.active,
    required this.triggered,
  });

  Remainder.fromJson(Map<String,Object?> json) : this(
    title: json['title']! as String ,
    active: json['active']! as bool,
    location: json['location']! as GeoPoint,
    notify_after: json['notify_after']! as Timestamp,
    triggered: json['triggered']! as bool,
  );

  Remainder copyWith({
    String? title,
    GeoPoint? location,
    Timestamp? notify_after,
     bool? active,
     bool? triggered,
  }){
    return Remainder(
        title: title??this.title,
        location: location??this.location,
        notify_after: notify_after??this.notify_after,
        active: active??this.active,
        triggered: triggered??this.triggered,
    );
  }

  Map<String,Object?> toJson(){
    return {
      'title':title,
      'active':active,
      'triggered':triggered,
      'location':location,
      'notify_after':notify_after,
    };
  }
}