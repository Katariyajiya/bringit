import 'package:flutter/material.dart';

class Custombutton extends StatelessWidget {
  final String text;
  const Custombutton({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 165,
      height: 39,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.black,
      ),
      child: Center(
        child: Text(text,
          style: TextStyle(
              color: Colors.white,
              fontSize:16,
              fontWeight: FontWeight.w600,
              fontFamily: 'Poppins'
          ),
        ),
      ),
    );
  }
}
