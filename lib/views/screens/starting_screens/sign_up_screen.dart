import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:google_lense_2/controllers/auth_controller.dart';
import 'package:google_lense_2/helpers/extensions.dart';
import 'package:google_lense_2/views/screens/starting_screens/login_screen.dart';

import '../../../helpers/colors.dart';
import '../../../helpers/constants.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var authController = Get.put(AuthController());
    var loading = false.obs;
    var emailController = TextEditingController();
    var passwordController = TextEditingController();
    return Scaffold(
      appBar: AppBar(),
      body:

      SingleChildScrollView(
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 200.0),
                child: Text("Create an \n account",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 36,
                        color: Colors.black)),
              ),
              SizedBox(height: 20),
              Container(
                padding: EdgeInsets.all(12),
        
                width: MediaQuery
                    .of(context)
                    .size
                    .width * 0.8,
                height: 60,
                decoration: BoxDecoration(
                  color: inputColor,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: borderColor,
                      width: 2
                  ),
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
              SizedBox(height: 40),
              Container(
                padding: EdgeInsets.all(12),
                width: MediaQuery
                    .of(context)
                    .size
                    .width * 0.8,
                height: 60,
                decoration: BoxDecoration(
                  color: inputColor,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: borderColor,
                      width: 2),
        
        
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
              SizedBox(height: 40),
              Container(
                padding: EdgeInsets.all(12),
                width: MediaQuery
                    .of(context)
                    .size
                    .width * 0.8,
                height: 60,
                decoration: BoxDecoration(
                  color: inputColor,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: borderColor,
                      width: 2),
        
        
                ),
                child: TextFormField(
                  controller: passwordController,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.lock),
                    suffixIcon: Icon(Icons.visibility_outlined),
                    hintText: "Confirm Password",
                    enabledBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    hintStyle: TextStyle(color: hintColor),
                  ),
                ),
              ),
              SizedBox(height: 10),
        
              Text("By clicking the Register button, you agree \n to the public offer",
        
                style: TextStyle(
                    color: inputColor
                ),
                textAlign: TextAlign.center,
              ),
        
              SizedBox(height: 70),
              GestureDetector(
                onTap: loading.value
                    ? null
                    : () async {
                  var email = emailController.text;
                  var password = passwordController.text;
        
                  loading.value = true;
        
                  try {
                    var response =
                    await authController.createUser(email, password);
                    loading.value = false;
        
                    if (response == 'success') {
                      // Access the user ID from the response
                      var userId = supabase.auth.currentUser?.id;
        
                      // Step 2: Insert the user into the database
                      if (userId != null) {
                        await supabase.from('users').insert({
                          'email': email,
                          'password': password,
                          'id': userId, // Use userId here
                        }).then((e) {
                          Get.showSnackbar(
                            GetSnackBar(
                              message: "User Created Successfully",
                              duration: Duration(
                                  seconds: 3), // Optional: Set duration
                            ),
                          );
                        }).catchError((e) {
                          Get.showSnackbar(GetSnackBar(
                            message: "User created already",
                            duration: Duration(seconds: 3),
                          ));
                        });
                      }
                    }
                  } catch (e) {
                    loading.value = false;
                    log("Error: ${e.toString()}");
                  }
                  emailController.clear();
                  passwordController.clear();
                },
                child: Container(
                  width: 350,
                  height: 60,
                  decoration: BoxDecoration(color: myPinkColor,
                      borderRadius: BorderRadius.circular(8)
                  ),
                  child: Center(child: Text("Create Account",
                      style:TextStyle(
                        color:Colors.white,
                        fontSize: 25,
                      ))),
                ),
              ),
              SizedBox(height: 100),
              Text("- OR Continue with",
                  style: TextStyle(
                      color: hintColor
                  )),
              SizedBox(height: 20),
              Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    buildIcon((){}, 'assets/images/googleLogo.png'),
                    SizedBox(width:15),
                    buildIcon((){},  'assets/images/appleLogo.png'),
                    SizedBox(width:15),
                    buildIcon((){},  'assets/images/faceBookLogo.jpg'),
        
                  ]),
              SizedBox(height:20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("I already have an account",
                    style:TextStyle(
                        color:Colors.black,
                        fontSize: 16
                    ),
                  ),
                  TextButton(onPressed: (){
                    context.openScreen(LoginScreen());
                  }, child: Text("Log In",
        
                      style:TextStyle(
                          color:myPinkColor,
                          fontWeight:FontWeight.bold,
                          fontSize: 16,
                          decoration: TextDecoration.underline,
                          decorationColor: myPinkColor
                      )
                  ))
                ],
              )
        
            ]),
      ),
    );

  }
  Widget buildIcon( VoidCallback onPressed, String imageUrl) {
    return GestureDetector(
      child: Container(
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.red, width: 2)
          ),
          child:Image.asset(imageUrl,
              height:40,
              width:40
          )


      ),
    );
  }

}
