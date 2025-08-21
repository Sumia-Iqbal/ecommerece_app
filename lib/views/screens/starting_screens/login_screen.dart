import 'dart:developer';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_lense_2/controllers/auth_controller.dart';
import 'package:google_lense_2/controllers/users_controller.dart';
import 'package:google_lense_2/helpers/colors.dart';
import 'package:google_lense_2/helpers/constants.dart';
import 'package:google_lense_2/helpers/extensions.dart';
import 'package:google_lense_2/views/screens/starting_screens/forget_password.dart';
import 'package:google_lense_2/views/screens/starting_screens/sign_up_screen.dart';

import 'get_started.dart';


class LoginScreen extends StatelessWidget {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var loading = false.obs;

  @override
  Widget build(BuildContext context) {
    var authController = Get.put(AuthController());
    var usersController = Get.put(UsersController());
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
          Padding(
            padding: const EdgeInsets.only(right: 200.0),
            child: Text("Welcome \n Back!",
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 36,
                    color: Colors.black)),
          ),
          SizedBox(height: 20),
          Container(
            padding: EdgeInsets.all(12),
            width: MediaQuery.of(context).size.width * 0.8,
            height: 55,
            decoration: BoxDecoration(
              color: inputColor,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: borderColor, width: 2),
            ),
            child: TextFormField(
              controller: emailController,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.person),
                hintText: "UserName or Email",
                enabledBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                hintStyle: TextStyle(color: hintColor),
              ),
            ),
          ),
          SizedBox(height: 50),
          Container(
            padding: EdgeInsets.all(12),
            width: MediaQuery.of(context).size.width * 0.8,
            height: 55,
            decoration: BoxDecoration(
              color: inputColor,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: borderColor, width: 2),
            ),
            child: TextFormField(
              controller: passwordController,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.lock),
                suffixIcon: Icon(Icons.visibility_outlined),
                hintText: "Your Password",
                enabledBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                hintStyle: TextStyle(color: hintColor),
              ),
            ),
          ),
          SizedBox(height: 5),
          TextButton(
            onPressed: () {
              context.openScreen(ForgetPassword());
            },
            child: Padding(
              padding: const EdgeInsets.only(left: 230.0),
              child: Text(
                "Forgot Password?",
                style: TextStyle(color: myPinkColor),
                textAlign: TextAlign.end,
              ),
            ),
          ),
          SizedBox(height: 70),
          GestureDetector(
            onTap: () async {
              var response = await authController.loginUser(
                  emailController.text, passwordController.text);
              if (response == 'success') {
                context.openScreen(GetStarted());
              } else {
                context.showSnackBar(response);
              }
            },
            child: Container(
              width: 350,
              height: 55,
              decoration: BoxDecoration(
                  color: myPinkColor, borderRadius: BorderRadius.circular(12)),
              child: Center(
                  child: Text("LogIn",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                      ))),
            ),
          ),
          SizedBox(height: 100),
          Text("- OR Continue with", style: TextStyle(color: hintColor)),
          SizedBox(height: 20),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            buildIcon(() {}, 'assets/images/googleLogo.png'),
            SizedBox(width: 15),
            buildIcon(() {}, 'assets/images/appleLogo.png'),
            SizedBox(width: 15),
            buildIcon(() {}, 'assets/images/faceBookLogo.jpg'),
          ]),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Create an Account",
                style: TextStyle(color: Colors.black, fontSize: 16),
              ),
              TextButton(
                  onPressed: () {
                    context.openScreen(SignUpScreen());
                  },
                  child: Text("Sign Up",
                      style: TextStyle(
                          color: myPinkColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          decoration: TextDecoration.underline,
                          decorationColor: myPinkColor)))
            ],
          )
        ]),
      ),
    );
  }

  Widget buildIcon(VoidCallback onPressed, String imageUrl) {
    return GestureDetector(
      child: Container(
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.red, width: 2)),
          child: Image.asset(imageUrl, height: 40, width: 40)),
    );
  }
}
