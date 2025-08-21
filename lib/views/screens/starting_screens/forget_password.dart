import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_lense_2/controllers/auth_controller.dart';
import 'package:google_lense_2/helpers/extensions.dart';

import '../../../helpers/colors.dart';


class ForgetPassword extends StatelessWidget {
 var emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var authController = Get.put(AuthController());
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.only(left:20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children:[

               Padding(
                 padding:EdgeInsets.only(right:140),
                 child: Text("Forgot  \n Password??",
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
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: borderColor, width: 2),
              ),
              child: TextFormField(
                controller: emailController,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.email),
                  hintText: "Enter your email address",
                  enabledBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  hintStyle: TextStyle(color: hintColor),
                ),
              ),
            ),
            SizedBox(height:50),
            Text("We will send you a message to set or reset \n your new Password",),
            SizedBox(height:20),
            GestureDetector(
              onTap: () async {
                var response = await authController.sendPasswordResetEmail(
                    emailController.text,);
                if (response == 'Password reset email sent successfully') {
                  context.showSnackBar("Password sent succesfully");
                } else {
                  context.showSnackBar(response);
                }
              },
              child: Container(
                width: 350,
                height: 55,
                decoration: BoxDecoration(
                    color: myPinkColor, borderRadius: BorderRadius.circular(8)),
                child: Center(
                    child: Text("Submit",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                        ))),
              ),
            ),

            ]
        ),
      )
    );
  }
}
