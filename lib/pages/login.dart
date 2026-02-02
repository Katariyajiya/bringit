import 'package:bringit/helper/customButton.dart';
import 'package:bringit/pages/onboarding.dart';
import 'package:bringit/pages/signup.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../helper/backButton.dart';
import 'home.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  FirebaseAuth auth = FirebaseAuth.instance;
  bool loading = false;

  void loginNow() async{
    setState(() {
      loading = true;
    });
    try{
      await auth.signInWithEmailAndPassword(email: email.text, password: password.text);
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(
          builder: (context)=>Home()), (value) => false );
    }catch(e){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(e.toString())));
    }finally{
      setState(() {
        loading = false;
      });
    }
  }

  void continueWithGoogle() async{
      String webClientId="992046831494-rpefq5cisu1o9tbp6cqr58mons4k71tl.apps.googleusercontent.com";
      try{
        GoogleSignIn signIn = GoogleSignIn.instance;
        await signIn.initialize(serverClientId:webClientId);
        GoogleSignInAccount account = await signIn.authenticate();
        GoogleSignInAuthentication googleAuth = account.authentication;

        final credential = GoogleAuthProvider.credential(
          idToken: googleAuth.idToken
        );
        setState(() {
          loading=true;
        });
        await auth.signInWithCredential(credential);
        Navigator.pushAndRemoveUntil(context,
            MaterialPageRoute(builder:(context)=>Home()),
            (value)=>false);
       }catch(e){
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString()))
        );
      }
      finally{
        setState(() {
          loading=false;
        });
      }
  }
 
  void resetPassword() async{
    setState(() {
      loading=true;
    });
    try{

      await auth.sendPasswordResetEmail(email:email.text);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Please check your email to reset password'),
        backgroundColor: Colors.green.shade300,
      ));

    }catch(e){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(e.toString()),
      ));
    }finally{
      setState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body:loading ?Center(child: CircularProgressIndicator(),) :SafeArea(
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
            
                SizedBox(height: MediaQuery.sizeOf(context).height/15,),
            
                // Title and subtitle
                const Text(
                  'Log in to BringIt',
                  style: TextStyle(
                    fontSize: 28,
                    fontFamily: 'Poppins',
                    color: Colors.black,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              //  const SizedBox(height: 8),
                const Text(
                  'enter your existing account details below',
                  style: TextStyle(
                    fontSize: 15,
                    fontFamily: 'Poppins',
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
            
                const SizedBox(height: 32),
            
                // Email field
                TextField(
                 controller: email,
                  obscureText: false,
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
                    hintText: 'Enter Email',
                    suffixIcon:  SizedBox(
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
            
                const SizedBox(height: 16),
            
                // Password field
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
                    hintText: 'Password',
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
            
                const SizedBox(height: 16),
            
                // Forgot password
                Center(
                  child: TextButton(
                    onPressed: () {},
                    child: InkWell(
                      onTap: ()=> resetPassword(),
                      child: const Text(
                        'Forgot Password?',
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          fontSize: 14,
                          fontFamily: 'Poppins',
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
               Center(child: GestureDetector(
                  onTap:()=> loginNow(),
                   child: Custombutton(text: "Log in"))),
            
                const SizedBox(height: 24),
            
                // Divider with "or"
                Row(
                  children: [
                    Expanded(
                      child: Divider(
                        color: Colors.grey.shade300,
                        thickness: 1,
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Text('or'),
                    ),
                    Expanded(
                      child: Divider(
                        color: Colors.grey.shade300,
                        thickness: 1,
                      ),
                    ),
                  ],
                ),
            
                const SizedBox(height: 24),
            
                // Google button
                GestureDetector(
                  onTap:  ()=> continueWithGoogle(),
                  child: SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        side: BorderSide(color: Colors.black),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        backgroundColor: Colors.white,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Replace with Image.asset('assets/google_logo.png', height: 20)
                         Container(
                             height: MediaQuery.sizeOf(context).height/40,
                             width:  MediaQuery.sizeOf(context).height/40,
                             child: Image.asset("assets/icons/google.png")),
                          SizedBox(width: 10),
                          Text(
                            'Continue with Google',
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
                ),
            
            //    const Spacer(),
            
                SizedBox(height: MediaQuery.sizeOf(context).height/40,),
                // Sign up text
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
                      GestureDetector(
                        onTap:()=> Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Signup()),
                        ),
                        child: Text(
                          "SignUp",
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
