import 'package:flutter/material.dart';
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
          child: Row(
            children: [
            ],
          ),
      ),
    );
  }
}
