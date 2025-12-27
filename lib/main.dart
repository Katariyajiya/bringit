import 'package:bringit/pages/activeRemainder.dart';
import 'package:bringit/pages/allRemainders.dart';
import 'package:bringit/pages/login.dart';
import 'package:bringit/pages/onboarding.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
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


