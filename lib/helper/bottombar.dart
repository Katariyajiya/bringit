import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../pages/activeRemainder.dart';
import '../pages/allRemainders.dart';
import '../pages/home.dart';
class CustomBottomBar extends StatelessWidget {
  const CustomBottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            blurRadius: 10,
            spreadRadius: 2,
            color: Colors.grey.shade400,
            offset: Offset(0, 3),
          )
        ],
      ),
      child: Container(
          color: Colors.white,
          height: 55,
          child: Padding(
            padding: const EdgeInsets.only(left: 60.0,right: 60),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                    onTap:()=> Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Allremainders()),
                    ),
                    child: Icon(MdiIcons.listBoxOutline,size: 30,)),
                GestureDetector(
                    onTap:()=> Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Home()),
                    ),
                    child: Icon(MdiIcons.homeOutline, size: 30,color: Colors.grey,)),
                GestureDetector(
                    onTap:()=> Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Activeremainder()),
                    ),
                    child: Icon(MdiIcons.storeMarker,size: 30,)),
              ],
            ),
          ),
      ),
    );
  }
}
