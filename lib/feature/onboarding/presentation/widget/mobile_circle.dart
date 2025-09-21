import 'package:flutter/material.dart';

Widget mobileCircle(String imagePath) {
  return Container(
    height: 80,
    width: 80,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(40),
      image: DecorationImage(
        image: AssetImage(imagePath),
        fit: BoxFit.fitWidth,
      ),
    ),
  );
}
