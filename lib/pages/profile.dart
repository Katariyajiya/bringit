import 'dart:io';

import 'package:bringit/helper/bottombar.dart';
import 'package:bringit/pages/home.dart';
import 'package:bringit/pages/login.dart';
import 'package:bringit/pages/signup.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {

  File? _image;
  final picker = ImagePicker();
  bool uploading = false;

  Future pickImage() async {
    final pickedFile =
    await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });

      uploadImageToFirebase();
    }
  }

  Future uploadImageToFirebase() async {
    if (_image == null) return;

    setState(() {
      uploading = true;
    });

    String uid = FirebaseAuth.instance.currentUser!.uid;

    Reference ref =
    FirebaseStorage.instance.ref().child("profileImages/$uid.jpg");

    await ref.putFile(_image!);

    String imageUrl = await ref.getDownloadURL();

    await FirebaseFirestore.instance
        .collection("User")
        .doc(uid)
        .update({
      "Image": imageUrl,
    });

    setState(() {
      uploading = false;
    });

    fetchUserData(); // refresh profile
  }



  User? currentUser = FirebaseAuth.instance.currentUser;
  Map<String, dynamic>? userData;

  void fetchUserData() async {
    if (currentUser != null) {
      DocumentSnapshot snapshot = await FirebaseFirestore.instance
          .collection('User')
          .doc(currentUser!.uid)
          .get();

      if (snapshot.exists) {
        setState(() {
          userData = snapshot.data() as Map<String, dynamic>;
        });
      }
    }
  }

  void logout(){
    FirebaseAuth.instance.signOut();
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchUserData();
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
    ),
                   child: GestureDetector(
                      onTap: pickImage,
                      child: CircleAvatar(
                        radius: 50,
                        backgroundImage: userData?["Image"] != null &&
                            userData!["Image"] != ""
                            ? NetworkImage(userData!["Image"])
                            : null,
                        child: userData?["Image"] == null ||
                            userData!["Image"] == ""
                            ? Icon(Icons.person, size: 50)
                            : null,
                      ),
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
          Text( userData?["Name"] ?? "",
            style: TextStyle(
              color: Colors.black,
              fontFamily: "Poppins",
              fontWeight: FontWeight.w700,
              fontSize: 20,
            ),
          ),
          Text( userData?["Email"] ?? "",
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
