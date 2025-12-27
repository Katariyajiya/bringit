import 'package:flutter/material.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

import '../helper/backButton.dart';
import '../helper/bottombar.dart';

class Allremainders extends StatefulWidget {
  const Allremainders({super.key});

  @override
  State<Allremainders> createState() => _AllremaindersState();
}

class _AllremaindersState extends State<Allremainders> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
              child: Text("My Remainders",
                  style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w700,
                      fontFamily: "Poppins",
                      fontSize: 24)
              ),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Container(
              padding: EdgeInsets.only(left: 20),
              //color: Colors.black,
              height: 210,
              child: Row(
                children: [
                  Container(
                    width: MediaQuery.sizeOf(context).width*0.6,
                    height: MediaQuery.sizeOf(context).height*0.16,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Color.fromRGBO(254, 232, 167,1),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 18,
                          offset: Offset(0, 15),
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 200.0),
                          child: Icon(Icons.check_circle_outline_outlined),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 10.0,left: 10),
                          child: Text("Rasmalai 1KG",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: "Poppins",
                                  fontSize: 20)
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text("Jayanti sweets",
                              style: TextStyle(
                                  color:  Color.fromRGBO(251, 188,5,1),
                                  fontWeight: FontWeight.w500,
                                  fontFamily: "Poppins",
                                  fontSize: 16)
                          ),
                        ),

                        Row(
                          children: [
                            LinearPercentIndicator(
                              animation: true,
                              animationDuration: 1000,
                              lineHeight: 5,
                              width: 190,
                              percent: 0.6,
                              linearStrokeCap: LinearStrokeCap.butt,
                              progressColor: Color.fromRGBO(52,168,83,1),
                              backgroundColor: Color.fromRGBO(52,168,83,0.2),
                              barRadius: Radius.circular(20),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 18.0),
                              child: Image.asset("assets/images/tracker.png",scale: 6,),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  SizedBox(width: 10,),
                  Container(
                    width: MediaQuery.sizeOf(context).width*0.6,
                    height: MediaQuery.sizeOf(context).height*0.16,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Color.fromRGBO(254, 232, 167,1),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 18,
                          offset: Offset(0, 15),
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 200.0),
                          child: Icon(Icons.check_circle_outline_outlined),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 10.0,left: 10),
                          child: Text("Rasmalai 1KG",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: "Poppins",
                                  fontSize: 20)
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text("Jayanti sweets",
                              style: TextStyle(
                                  color:  Color.fromRGBO(251, 188,5,1),
                                  fontWeight: FontWeight.w500,
                                  fontFamily: "Poppins",
                                  fontSize: 16)
                          ),
                        ),

                        Row(
                          children: [
                            LinearPercentIndicator(
                              animation: true,
                              animationDuration: 1000,
                              lineHeight: 5,
                              width: 190,
                              percent: 0.6,
                              linearStrokeCap: LinearStrokeCap.butt,
                              progressColor: Color.fromRGBO(52,168,83,1),
                              backgroundColor: Color.fromRGBO(52,168,83,0.2),
                              barRadius: Radius.circular(20),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 18.0),
                              child: Image.asset("assets/images/tracker.png",scale: 6,),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  SizedBox(width: 10,),
                  Container(
                    width: MediaQuery.sizeOf(context).width*0.6,
                    height: MediaQuery.sizeOf(context).height*0.16,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Color.fromRGBO(254, 232, 167,1),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 18,
                          offset: Offset(0, 15),
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 200.0),
                          child: Icon(Icons.check_circle_outline_outlined),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 10.0,left: 10),
                          child: Text("Rasmalai 1KG",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: "Poppins",
                                  fontSize: 20)
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text("Jayanti sweets",
                              style: TextStyle(
                                  color:  Color.fromRGBO(251, 188,5,1),
                                  fontWeight: FontWeight.w500,
                                  fontFamily: "Poppins",
                                  fontSize: 16)
                          ),
                        ),

                        Row(
                          children: [
                            LinearPercentIndicator(
                              animation: true,
                              animationDuration: 1000,
                              lineHeight: 5,
                              width: 190,
                              percent: 0.6,
                              linearStrokeCap: LinearStrokeCap.butt,
                              progressColor: Color.fromRGBO(52,168,83,1),
                              backgroundColor: Color.fromRGBO(52,168,83,0.2),
                              barRadius: Radius.circular(20),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 18.0),
                              child: Image.asset("assets/images/tracker.png",scale: 6,),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  SizedBox(width: 10,)


                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 20.0),
              child: Text("Upcoming Task's",style: TextStyle(
                  color: Color.fromRGBO(0,0,0,79),
                  fontWeight: FontWeight.w600,
                  fontFamily: "Poppins",
                  fontSize: 20,
              ),
                      ),
            ),
          ),
          SizedBox(height: 15,),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: const [
                TaskTile(
                  text: 'Lunch with emma',
                  color: Color.fromRGBO(52,168,83,1),
                ),
                SizedBox(height: 10,),                TaskTile(
                  text: 'pay laundary bills',
                  color: Color.fromRGBO(52,168,83,1),
                ),
                SizedBox(height: 10,),                TaskTile(
                  text: 'bring pesticide for tulips',
                  color: Color.fromRGBO(52,168,83,1),
                  completed: true,
                ),
                SizedBox(height: 10,),                TaskTile(
                  text: 'pay laundary bills',
                  color: Color(0xFFF1C40F),
                ),
                SizedBox(height: 10,),                TaskTile(
                  text: 'Lunch with emma',
                  color: Color.fromRGBO(52,168,83,1),
                ),
                // SizedBox(height: 10,),
                // TaskTile(
                //   text: 'Lunch with emma',
                //   color: Color.fromRGBO(52,168,83,1),
                // ),


              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TaskTile extends StatelessWidget {
  final String text;
  final Color color;
  final bool completed;

  const TaskTile({
    super.key,
    required this.text,
    required this.color,
    this.completed = false,
  });

  @override
  Widget build(BuildContext context) {
    const tileGrey = Color(0xFFF5F5F5);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 22),
      decoration: BoxDecoration(
        color: tileGrey,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(
            completed ? Icons.check_circle : Icons.radio_button_unchecked,
            size: 20,
            color: color,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                fontFamily: "Poppins",
                decoration:
                completed ? TextDecoration.lineThrough : TextDecoration.none,
                color: completed ? Colors.grey[500] : Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

