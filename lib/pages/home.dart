import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:bringit/pages/login.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:permission_handler/permission_handler.dart';

import '../helper/bottombar.dart';
import '../services/location_remainder.dart';
import 'addTask.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  FirebaseAuth auth = FirebaseAuth.instance;


  void logout() async{
    try {
      await auth.signOut();
      Navigator.pushAndRemoveUntil(context,MaterialPageRoute(
          builder: (context) => LoginScreen()) ,
          (value) => false);
    }catch(e){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(e.toString())));
    }
  }

@override
  void initState() {
    // TODO: implement initState
    super.initState();
    requestLocationPermission();

    AwesomeNotifications().isNotificationAllowed().then((isAllowed) {
      if (!isAllowed) {
        AwesomeNotifications().requestPermissionToSendNotifications();
      }
    });

    LocationReminderListener.start();

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: CustomBottomBar(),
      body: Stack(
        children:[
          Stack(
          children: [
            Center(
              child: Container(
                height: MediaQuery.sizeOf(context).height/1.4,
                width: MediaQuery.sizeOf(context).width/1.1,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Image.asset("assets/images/map.png")),
            ),
            Container(
              width: double.infinity,
              height: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.center,
                  colors: [
                   Colors.white,          // top color
                    Colors.white70,        // middle
                    Colors.white10,        // near bottom
                  ],
                ),
              ),
            ),
            Container(
              width: double.infinity,
              height: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.center,
                  colors: [
                    Colors.white,
                    Colors.white70,
                    Colors.white10,
                  ],
                ),
              ),
            ),
          ],
        ),
          Positioned(
            top: MediaQuery.sizeOf(context).height/30 ,
            left: MediaQuery.sizeOf(context).width/25,
            child: Text(
              "BringIt",
              style: TextStyle(
                  color:Colors.black,
                  fontFamily: 'Poppins',
                  fontSize: 33,
                  fontWeight: FontWeight.w800

              ),
            ),
          ),



          // Positioned(
          //     top: MediaQuery.sizeOf(context).height/18 ,
          //     left: MediaQuery.sizeOf(context).width/1.2,
          //     child: GestureDetector(
          //         onTap: ()=> logout(),
          //         child: Icon(Icons.settings,size: 25,))),
          //


          Positioned(
            top: MediaQuery.sizeOf(context).height/8,
            left: MediaQuery.sizeOf(context).width/12,
            child: Container(
              padding: EdgeInsets.only(left: 20,top: 15),
              width: MediaQuery.sizeOf(context).width/1.2,
              height: MediaQuery.sizeOf(context).height/8,
              decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(15)
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset("assets/images/arrow.png",scale: 2.5,),
                  SizedBox(height: 10),
                  Text(
                    "Choose a place and we’ll remind\nyou there",
                    style: TextStyle(
                        color:Colors.black,
                        fontFamily: 'Poppins',
                        fontSize: 16,
                        fontWeight: FontWeight.w500

                    ),
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment(-2, 0.65),
            child: GestureDetector(
              onTap:()=> Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Addtask()),
                    ),
              child: Container(
                height:  MediaQuery.sizeOf(context).height/11,
                decoration: BoxDecoration(
                  // color: Color.fromRGBO(244,209,35,1),
                  color: Color.fromRGBO(251,202,54,1),
                  shape:BoxShape.circle,
                ),
                child: Center(
                  child: Image.asset("assets/images/add.png",scale: 2.3,),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment(-0.36, 0.74),
            child: SizedBox(
                width: 50,
                height: 60,
                child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        overlayColor: Colors.grey.withOpacity(0.2),
                          shape: const CircleBorder(
                            side: BorderSide(
                            color: Colors.grey,
                            width: 0.2,
                            ),
                            ),
                              elevation: 8,
                              shadowColor: Colors.black54,
                              backgroundColor: Colors.white,
                              padding: EdgeInsets.zero,
                            ),
                         // onPressed: () => Navigator.pop(context),
                          onPressed: () {  },
                          child: Center(
                        child:  Image.asset("assets/images/location.png",scale: 2.5,),
                ),
                ),
                ),
                ),
          Align(
            alignment: Alignment(0.36, 0.74),
            child: SizedBox(
              width: 50,
              height: 60,
              child: ElevatedButton(

                style: ElevatedButton.styleFrom(
                  overlayColor: Colors.grey.withOpacity(0.2),
                  shape: const CircleBorder(
                    side: BorderSide(
                      color: Colors.grey,
                      width: 0.2,
                    ),
                  ),
                  elevation: 8,
                  shadowColor: Colors.black54,
                  backgroundColor: Colors.white,
                  padding: EdgeInsets.zero,
                ),
               // onPressed: () => Navigator.pop(context),
                onPressed: () {
                  AwesomeNotifications().createNotification(
                    content: NotificationContent(
                      id: 1,
                      channelKey:  "basic_channel",
                      title: "Hey You Reached your Location",
                      body: "Complete your tasks now",
                    ),
                  );
                },
                child: Center(
                  child:  Image.asset("assets/images/bell.png",scale: 2.5,),
                ),
              ),
            ),
          ),


        ]
      ),
    );
  }

  Future<void> requestLocationPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      openAppSettings();
    }
  }

}
