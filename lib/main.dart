import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:bringit/pages/activeRemainder.dart';
import 'package:bringit/pages/addTask.dart';
import 'package:bringit/pages/allRemainders.dart';
import 'package:bringit/pages/home.dart';
import 'package:bringit/pages/login.dart';
import 'package:bringit/pages/onboarding.dart';
import 'package:bringit/pages/profile.dart';
import 'package:bringit/services/google_map_screen.dart';
import 'package:bringit/services/map_page.dart';
import 'package:bringit/services/notification_controller.dart';
import 'package:bringit/services/search_location.dart';
import 'package:bringit/services/set_Location.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'db_services/pages/datashowpage.dart';
import 'features/auth/firebase_options.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,);
  FirebaseFirestore.instance.settings = const Settings(
    persistenceEnabled: true,
  );
  await AwesomeNotifications().initialize(
    null,
    [
      NotificationChannel(
          channelGroupKey: "basic_channel_group",
          channelKey: "basic_channel",
          channelName: "Basic Notification",
          channelDescription: "Basic notfication channel",
      )
    ],
    channelGroups: [
      NotificationChannelGroup(
          channelGroupKey: "basic_channel_group",
          channelGroupName: "Basic Group")
    ]
  );

  bool isAllowedToSendNotification = await AwesomeNotifications().isNotificationAllowed();
    if(!isAllowedToSendNotification){
      AwesomeNotifications().requestPermissionToSendNotifications();
    }

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // This widget is the root of your application.

  @override
  void initState() {
    // TODO: implement initState
    AwesomeNotifications().setListeners(
        onActionReceivedMethod:NotificationController.onActionReceivedMethod,
        onNotificationCreatedMethod:    NotificationController.onNotificationCreatedMethod,
        onNotificationDisplayedMethod:  NotificationController.onNotificationDisplayedMethod,
        onDismissActionReceivedMethod:  NotificationController.onDismissActionReceivedMethod,
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
       // colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:Onboarding(),
    );
  }
}


