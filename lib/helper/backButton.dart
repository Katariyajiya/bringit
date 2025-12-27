import 'package:flutter/material.dart';

class Backbutton extends StatelessWidget {
  const Backbutton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 40,
      height: 40,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          overlayColor: Colors.grey.withOpacity(0.2),
          shape: const CircleBorder(
            side: BorderSide(
              color: Colors.grey,   // border color
              width: 0.2,              // border width
            ),
          ),
          elevation: 8,
          shadowColor: Colors.black54,
          backgroundColor: Colors.white,
          padding: EdgeInsets.zero,
        ),
        onPressed: () => Navigator.pop(context),
        child: Center(
          child: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.black,
            size: 20,
          ),
        ),
      ),
    );
  }
}
