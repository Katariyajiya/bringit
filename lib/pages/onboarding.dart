import 'package:bringit/helper/customButton.dart';
import 'package:bringit/pages/login.dart';
import 'package:flutter/material.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          //mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
                SizedBox(
                  height: MediaQuery.sizeOf(context).width/3.2,
                ),
                Text("BringIt",
                style: TextStyle(
                  color: Colors.black,
                  fontSize:35,
                  fontWeight: FontWeight.w800,
                  fontFamily: 'Poppins'
                ),
                ),
            SizedBox(
              height: MediaQuery.sizeOf(context).width/15,
            ),
            Center(
              child: Image.asset("assets/images/man.png",
                  fit: BoxFit.cover,
                  //color: Colors.black,
                  width: 345,height: 345,
              ),
            ),
            SizedBox(
              height: MediaQuery.sizeOf(context).width/10,
            ),
            Text("Stay on track effortlessly",
              style: TextStyle(
                  color: Colors.black,
                  fontSize:20,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Poppins'
              ),
            ),
            Text("Create reminders that notify you right\nwhere you need them.",
              style: TextStyle(
                  color: Colors.black,
                  fontSize:15,
                  fontWeight: FontWeight.w300,
                  fontFamily: 'Poppins'
              ),
            ),
            SizedBox(
              height: MediaQuery.sizeOf(context).width/8,
            ),
            Center(
                child:
                GestureDetector(
                    onTap:()=> Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                    ),
                    child: Custombutton(text: "Get Started"))),
          ],
        ),
      ),
    );
  }
}
