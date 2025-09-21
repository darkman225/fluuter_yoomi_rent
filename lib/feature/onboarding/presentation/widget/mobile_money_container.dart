import 'package:flutter/material.dart';
import 'package:flutter_yoomi_rent/feature/onboarding/presentation/widget/mobile_circle.dart';

Widget mobileMoneyContainer() {
  return Stack(
    children: [
      Image.asset(
        "assets/gif/cellphone.gif",
        fit: BoxFit.cover,
        width: double.infinity,
      ),
      Positioned(
        top: 0,
        left: 0,
        child: Column(
          children: [
            SizedBox(height: 25),
            mobileCircle("assets/images/wave.jpeg"),
          ],
        ),
      ),
      Positioned(
        top: 0,
        right: 0,
        child: Row(
          children: [
            mobileCircle("assets/images/oci.png"),
            SizedBox(width: 20),
          ],
        ),
      ),
      Positioned(
        bottom: 0,
        right: 0,
        child: Column(
          children: [
            mobileCircle("assets/images/moov_ci.jpeg"),
            SizedBox(height: 50),
          ],
        ),
      ),
      Positioned(
        bottom: 0,
        left: 0,
        child: Column(
          children: [
            SizedBox(width: 20),
            Row(
              children: [
                SizedBox(width: 10),
                mobileCircle("assets/images/mtn_money.jpeg"),
              ],
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    ],
  );
}
