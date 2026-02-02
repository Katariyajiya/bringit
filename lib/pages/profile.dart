import 'package:bringit/helper/bottombar.dart';
import 'package:bringit/pages/home.dart';
import 'package:bringit/pages/login.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:flutter/material.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {

  void logout(){
    FirebaseAuth.instance.signOut();
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: CustomBottomBar(),
      body: Column(
        children: [
          Stack(
            children: [
              Container(
                height: MediaQuery.sizeOf(context).height/3,
                color: Colors.white,
              ),
              Container(
                color: Colors.black,
                height: MediaQuery.sizeOf(context).height/4.5,
                width: MediaQuery.sizeOf(context).width,
              ),
              Positioned(
                top: MediaQuery.sizeOf(context).height/6 ,
                left: MediaQuery.sizeOf(context).width/12,
                child: Container(
                  height: 130,
                  width: 130,
                  decoration: BoxDecoration(
                    // color: Color.fromRGBO(244,209,35,1),
                    color: Colors.white,
                    shape:BoxShape.circle,
                    border: Border.all(
                      color: Colors.white,
                      width: 6
                    ),
                    image: DecorationImage(image: AssetImage('assets/images/sweet.png'),fit: BoxFit.cover)
                  ),

                ),
              ),
              Positioned(
                top: MediaQuery.sizeOf(context).height/12 ,
                left: MediaQuery.sizeOf(context).width/15,
                child: Text("BringIt",
                  style: TextStyle(
                      color: Colors.white,
                      fontFamily: "Poppins",
                      fontWeight: FontWeight.w700,
                      fontSize: 33,
                  ),
                ),
              ),
            ],
          ),
            Container(
            width: MediaQuery.sizeOf(context).width/1.1,
            height: MediaQuery.sizeOf(context).height/5,

            margin: const EdgeInsets.only(bottom: 15),
            padding: const EdgeInsets.only(left: 18,right: 18,top: 15,bottom: 4),
            decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
            color: Colors.black26,
            width: 0.2
        ),
            boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 4,
                offset: Offset(0, 2),
                spreadRadius: 1,
                ),
                ],
            ),
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Sophia",
            style: TextStyle(
              color: Colors.black,
              fontFamily: "Poppins",
              fontWeight: FontWeight.w700,
              fontSize: 20,
            ),
          ),
          Text("Sophia@gmail.com",
            style: TextStyle(
              color: Colors.black,
              fontFamily: "Poppins",
              fontWeight: FontWeight.w300,
              fontSize: 15,
            ),
          ),
          SizedBox(height: MediaQuery.sizeOf(context).height/40,),
          Text("Add your tasks and never miss what matters.",
            style: TextStyle(
              color: Colors.black,
              fontFamily: "Poppins",
              fontWeight: FontWeight.w400,
              fontSize: 14,
            ),
          ),

          ],
        ),
        ),

          Container(
            width: MediaQuery.sizeOf(context).width/1.1,
            height: MediaQuery.sizeOf(context).height/18,

           // margin: const EdgeInsets.only(bottom: 15),
            padding: const EdgeInsets.only(left: 18,right: 18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                  color: Colors.grey.shade400,
                  width: 0.4
              ),
    ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Center(
                  child: InkWell(
                    onTap: ()=>logout(),
                    child: Text("Logout",
                      style: TextStyle(
                        color: Colors.red,
                        fontFamily: "Poppins",
                        fontWeight: FontWeight.w400,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                    onTap: ()=>logout(),
                    child: Image.asset("assets/images/img.png",scale: 3,))
              ],
            )
          ),


        ],
      ),

    );
  }
}
