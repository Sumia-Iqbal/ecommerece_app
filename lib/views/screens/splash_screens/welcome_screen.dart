import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_lense_2/helpers/colors.dart';
import 'package:google_lense_2/views/screens/splash_screens/boarding_screen.dart';



class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 2), () {
      Get.offAll(BoardingScreen());
    });
    return Scaffold(
    body:Center(
      child:Image.asset('assets/images/logoipsum-255 1.png',
        height: 100,

      )
    )
    );
  }
}
