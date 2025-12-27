import 'package:bringit/helper/bottombar.dart';
import 'package:flutter/material.dart';

import '../helper/backButton.dart';

class Activeremainder extends StatefulWidget {
  const Activeremainder({super.key});

  @override
  State<Activeremainder> createState() => _ActiveremainderState();
}

class _ActiveremainderState extends State<Activeremainder> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: CustomBottomBar(),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(top: 40,left: 20),
            child: Align(
                alignment: Alignment.topLeft,
                child: Backbutton()),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20.0,top: 25),
            child: Align(
              alignment: Alignment.topLeft,
              child: Text("Active Remainders",
                  style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w700,
                      fontFamily: "Poppins",
                      fontSize: 24)
              ),
            ),
          ),
          SizedBox(height: 20,),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              "assets/images/map.png",
              height: MediaQuery.sizeOf(context).height / 1.8,
              width: MediaQuery.sizeOf(context).width / 1.06,
              fit: BoxFit.cover,
            ),
          ),

          SizedBox(height: 10,),
          Container(
            height: MediaQuery.sizeOf(context).height*0.17,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  SizedBox(width: 10,),
                  Container(
                    width: MediaQuery.sizeOf(context).width*0.74,
                    height: MediaQuery.sizeOf(context).height*0.102,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 18,
                          offset: Offset(0, 3),
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Image.asset("assets/images/sweet.png",scale: 1.3,),
                            ),
                            Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 28.0),
                                  child: Row(
                                    children: [
                                     Icon(  Icons.location_on_outlined,size: 20,color: Colors.grey),
                                     Text("lat:405,long:708",style: TextStyle(fontFamily: "Poppins",color: Colors.grey),)
                                    ],
                                  ),
                                ),
                                Text("Rasmalai 1KG",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: "Poppins",
                                        fontSize: 16
                                    )
                                ),
                              ],
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 55.0,right: 10),
                          child: Text("OPEN",style: TextStyle(
                            fontFamily: "Poppins",
                            fontWeight: FontWeight.w700,
                            color: Colors.lightGreenAccent,
                          ),),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 10),
                  Container(
                    width: MediaQuery.sizeOf(context).width*0.74,
                    height: MediaQuery.sizeOf(context).height*0.102,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 18,
                          offset: Offset(0, 3),
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Image.asset("assets/images/sweet.png",scale: 1.3,),
                            ),
                            Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 28.0),
                                  child: Row(
                                    children: [
                                      Icon(  Icons.location_on_outlined,size: 20,color: Colors.grey),
                                      Text("lat:405,long:708",style: TextStyle(fontFamily: "Poppins",color: Colors.grey),)
                                    ],
                                  ),
                                ),
                                Text("Rasmalai 1KG",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: "Poppins",
                                        fontSize: 16
                                    )
                                ),
                              ],
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 55.0,right: 10),
                          child: Text("OPEN",style: TextStyle(
                            fontFamily: "Poppins",
                            fontWeight: FontWeight.w700,
                            color: Colors.lightGreenAccent,
                          ),),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 10),
                  Container(
                    width: MediaQuery.sizeOf(context).width*0.74,
                    height: MediaQuery.sizeOf(context).height*0.102,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 18,
                          offset: Offset(0, 3),
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Image.asset("assets/images/sweet.png",scale: 1.3,),
                            ),
                            Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 28.0),
                                  child: Row(
                                    children: [
                                      Icon(  Icons.location_on_outlined,size: 20,color: Colors.grey),
                                      Text("lat:405,long:708",style: TextStyle(fontFamily: "Poppins",color: Colors.grey),)
                                    ],
                                  ),
                                ),
                                Text("Rasmalai 1KG",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                        fontFamily: "Poppins",
                                        fontSize: 16
                                    )
                                ),
                              ],
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 55.0,right: 10),
                          child: Text("OPEN",style: TextStyle(
                            fontFamily: "Poppins",
                            fontWeight: FontWeight.w700,
                            color: Colors.lightGreenAccent,
                          ),),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
