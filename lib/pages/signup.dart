import 'package:bringit/pages/login.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../helper/backButton.dart';
import '../helper/customButton.dart';
import 'home.dart';
import 'onboarding.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController name = TextEditingController();


  FirebaseAuth auth = FirebaseAuth.instance;
  bool loading = false;

  void registerNow() async {
    setState(() {
      loading = true;
    });

    try {
      UserCredential userCredential =
      await auth.createUserWithEmailAndPassword(
        email: email.text.trim(),
        password: password.text.trim(),
      );

      String uid = userCredential.user!.uid;

      await FirebaseFirestore.instance.collection('User').doc(uid).set({
        "Name": name.text.trim(),
        "Email": email.text.trim(),
        "Image": "",
        "createdAt": Timestamp.now(),
      });

      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => Home()));
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      setState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body:  loading ?Center(child: CircularProgressIndicator(),) :SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Back button
                SizedBox(height: MediaQuery.sizeOf(context).height/15,),
                GestureDetector(
                    onTap: ()=> Navigator.push(context,
                        MaterialPageRoute(builder: (context)=>Onboarding())),
                    child: Backbutton()),
            
                SizedBox(height: MediaQuery.sizeOf(context).height/12,),
            
                const Text(
                  'SignUp to BringIt',
                  style: TextStyle(
                    fontSize: 28,
                    fontFamily: 'Poppins',
                    color: Colors.black,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                //  const SizedBox(height: 8),
                const Text(
                  'enter your details below',
                  style: TextStyle(
                    fontSize: 15,
                    fontFamily: 'Poppins',
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
            
                const SizedBox(height: 40),
                Text("Username",
                 style: TextStyle(
                     color:Colors.black,
                     fontFamily: 'Poppins',
                     fontSize: 16,
                     fontWeight: FontWeight.w600
                 ),
                ),
                TextField(
                  controller: name,
                  style: TextStyle(
                      color:Colors.black,
                      fontFamily: 'Poppins',
                      fontSize: 16,
                      fontWeight: FontWeight.w400
                  ),
                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color:Colors.black,
                        width: 1,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.grey, // normal state border
                        width: 1,
                      ),
                    ),
                    hintText: 'Enter Username',
                    suffixIcon:  SizedBox(
                      width: 32,        // total slot width for the icon
                      child: Center(
                        child: Image.asset(
                          "assets/icons/avatar.png",
                          width: 20,     // real icon size
                          height: 20,
                        ),
                      ),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                const SizedBox(height: 25),
            
                Text("Email",
                  style: TextStyle(
                      color:Colors.black,
                      fontFamily: 'Poppins',
                      fontSize: 16,
                      fontWeight: FontWeight.w600
                  ),
                ),
                TextField(
                  controller: email,
                  style: TextStyle(
                      color:Colors.black,
                      fontFamily: 'Poppins',
                      fontSize: 16,
                      fontWeight: FontWeight.w400
                  ),
                  obscureText: false,
                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color:Colors.black,
                        width: 1,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.grey, // normal state border
                        width: 1,
                      ),
                    ),
                    hintText: 'Enter Email',
                    suffixIcon: SizedBox(
                      width: 32,        // total slot width for the icon
                      child: Center(
                        child: Image.asset(
                          "assets/icons/email1.png",
                          width: 20,     // real icon size
                          height: 20,
                        ),
                      ),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                const SizedBox(height: 25),
            
                Text("Password",
                  style: TextStyle(
                      color:Colors.black,
                      fontFamily: 'Poppins',
                      fontSize: 16,
                      fontWeight: FontWeight.w600
                  ),
                ),
                TextField(
                  controller: password,
                  style: TextStyle(
                      color:Colors.black,
                      fontFamily: 'Poppins',
                      fontSize: 16,
                      fontWeight: FontWeight.w400
                  ),
                  obscureText: true,
                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color:Colors.black,
                        width: 1,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.grey, // normal state border
                        width: 1,
                      ),
                    ),
                    hintText: 'Enter Password',
                    suffixIcon: SizedBox(
                      width: 32,        // total slot width for the icon
                      child: Center(
                        child: Image.asset(
                          "assets/icons/password1.png",
                          width: 20,     // real icon size
                          height: 20,
                        ),
                      ),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
            
                SizedBox(height: MediaQuery.sizeOf(context).height/15,),
                Center(child: GestureDetector(
                    onTap: ()=> registerNow(),
                    child: Custombutton(text: "Sign Up"))),
                SizedBox(height: MediaQuery.sizeOf(context).height/40,),
                Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text("Don’t have an account? ",
                        style: TextStyle(
                            color:Colors.black,
                            fontFamily: 'Poppins',
                            fontSize: 13,
                            fontWeight: FontWeight.w500
            
                        ),
                      ),
                      InkWell(
                        onTap:()=> Navigator.push(context,
                            MaterialPageRoute(builder: (context)=>LoginScreen())),
                        child: Text(
                          "SignIn",
                          style: TextStyle(
                              color:Colors.black,
                              fontFamily: 'Poppins',
                              fontSize: 13,
                              fontWeight: FontWeight.w700
            
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            
              ],
            ),
          ),
        ),
      ),
    );
  }
}
