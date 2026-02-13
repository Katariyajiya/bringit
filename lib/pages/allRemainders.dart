import 'package:bringit/db_services/services/db_services.dart';
import 'package:bringit/pages/addTask.dart';
import 'package:flutter/material.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

import '../db_services/model/remainder.dart';
import '../helper/backButton.dart';
import '../helper/bottombar.dart';

class Allremainders extends StatefulWidget {
  const Allremainders({super.key});

  @override
  State<Allremainders> createState() => _AllremaindersState();
}

class _AllremaindersState extends State<Allremainders> {

  DbServices _services = DbServices();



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
          SizedBox(height: MediaQuery.sizeOf(context).height/15,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Let’s add something to remember',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                      ),
                   //   SizedBox(height: 8),
                      Divider(thickness: 1),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                GestureDetector(
                  onTap: ()=>Navigator.push(context, MaterialPageRoute(builder: (context)=>Addtask())),
                  child: Container(
                    height: 44,
                    width: 44,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(Icons.add, color: Colors.white,size: 30,),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: MediaQuery.sizeOf(context).height/30,),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Container(
              padding: EdgeInsets.only(left: 20),
              //color: Colors.black,
              height: 120,
              child: Row(
                children: [
                  Container(
                    width: MediaQuery.sizeOf(context).width*0.6,
                    height: MediaQuery.sizeOf(context).height*0.118,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color:Color(0xFFF2F2F2),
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
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 205.0,top: 5),
                          child: Icon(Icons.check_circle_outline_outlined,size: 18,),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 0.0,left: 10),
                          child: Text("Rasmalai 1KG",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: "Poppins",
                                  fontSize: 14)
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text("Jayanti sweets",
                              style: TextStyle(
                                  color:  Colors.black.withOpacity(0.3),
                                  fontWeight: FontWeight.w500,
                                  fontFamily: "Poppins",
                                  fontSize: 12)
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
                              padding: const EdgeInsets.only(bottom: 15.0),
                              child: Image.asset("assets/images/greyloc.png",scale: 5,),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  SizedBox(width: 10,),
                  Container(
                    width: MediaQuery.sizeOf(context).width*0.6,
                    height: MediaQuery.sizeOf(context).height*0.118,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color:Color(0xFFF2F2F2),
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
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 205.0,top: 5),
                          child: Icon(Icons.check_circle_outline_outlined,size: 18,),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 0.0,left: 10),
                          child: Text("Rasmalai 1KG",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: "Poppins",
                                  fontSize: 14)
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text("Jayanti sweets",
                              style: TextStyle(
                                  color:  Colors.black.withOpacity(0.3),
                                  fontWeight: FontWeight.w500,
                                  fontFamily: "Poppins",
                                  fontSize: 12)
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
                              padding: const EdgeInsets.only(bottom: 15.0),
                              child: Image.asset("assets/images/greyloc.png",scale: 5,),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  SizedBox(width: 10,),




                ],
              ),
            ),
          ),
          SizedBox(height: MediaQuery.sizeOf(context).width*0.08,),
          Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 20.0),
              child: Text("Upcoming Task's",style: TextStyle(
                  color: Color.fromRGBO(0,0,0,79),
                  fontWeight: FontWeight.w600,
                  fontFamily: "Poppins",
                  fontSize: 18,
              ),
                      ),
            ),
          ),
          SizedBox(height: MediaQuery.sizeOf(context).width*0.05,),

          Expanded(
            child: StreamBuilder(
              stream: _services.getTodos(),
              builder: (context, snapshot) {

                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(child: Text("No reminders yet"));
                }

                final reminders = snapshot.data!.docs;


                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  itemCount: reminders.length,
                  itemBuilder: (context, index) {

                    final reminder =
                    reminders[index].data() as Remainder;

                    final doc = reminders[index];
                    final todoId = doc.id;

                    final date = reminder.notify_after.toDate();

                    return GestureDetector(

                      onLongPress: () async {
                        final shouldDelete = await showDialog<bool>(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: const Text("Delete reminder?",style:
                            TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                                color: Colors.red),),
                            content: const Text("This action cannot be undone.",style:
                            TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: Colors.black),),
                            backgroundColor: Colors.white,
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context, false),
                                child: const Text("Cancel",style:
                                TextStyle(
                                  fontFamily: 'Poppins',
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black),),
                              ),
                              TextButton(
                                onPressed: () => Navigator.pop(context, true),
                                child: const Text("Delete",style:
                                TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black),),
                              ),
                            ],
                          ),
                        );

                        if (shouldDelete == true) {
                          _services.deleteTodo(todoId);
                        }
                      },

                      child: Container(
                        height: MediaQuery.sizeOf(context).height / 8,
                        margin: const EdgeInsets.only(bottom: 15),
                        padding: const EdgeInsets.fromLTRB(18, 15, 18, 4),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Colors.black26, width: 0.2),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    reminder.title,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: "Poppins",
                                    ),
                                    maxLines: 1,
                                   // softWrap: true,
                                  ),
                                ),
                                Icon(
                                  reminder.triggered
                                      ? Icons.check_circle
                                      : Icons.radio_button_unchecked,
                                  color: const Color(0xFF33C37C),
                                  size: 20,
                                ),
                              ],
                            ),

                            const SizedBox(height: 4),

                            Text(
                              "${reminder.location.latitude.toStringAsFixed(4)}, "
                                  "${reminder.location.longitude.toStringAsFixed(4)}",
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 13,
                                fontFamily: "Poppins",
                              ),
                            ),

                            const Divider(height: 12, thickness: 0.5),

                            Text(
                              "${date.day}/${date.month}/${date.year}  "
                                  "${date.hour}:${date.minute.toString().padLeft(2, '0')}",
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 13,
                                fontFamily: "Poppins",
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}



