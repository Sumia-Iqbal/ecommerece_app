import 'package:flutter/material.dart';
import 'package:google_lense_2/helpers/colors.dart';
import 'package:google_lense_2/helpers/extensions.dart';

import 'home_screen.dart';


class GetStarted extends StatelessWidget {
  const GetStarted({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Stack(
        children:[
          Image.asset('assets/images/unsplash_fouVDmGXoPI (1).png'),
          Padding(
            padding: const EdgeInsets.only(top:650.0),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: SingleChildScrollView(
                child: Column(
                  children:[
                     Text("You want \n Authentic, here \n you go!",
                     textAlign: TextAlign.center,
                     style:TextStyle(
                       color:Colors.white,
                       fontWeight: FontWeight.bold,
                       fontSize:40
                     )
                     ),
                    Text( 'Find it here, buy it now!',
                        textAlign: TextAlign.center,
                        style:TextStyle(
                            color:Colors.white,
                
                            fontSize:14
                        )
                    ),
                    SizedBox(height:30),
                    GestureDetector(
                      onTap:(){
                        context.openScreen(HomeScreen());
                      },
                      child:Container(
                        height:55,
                        width:279,
                        decoration:BoxDecoration(
                          color:myPinkColor,
                          borderRadius: BorderRadius.circular(7)
                
                        ),
                        child: Center(
                          child:Text("Get Started",
                          style:(TextStyle(
                            color:Colors.white,
                            fontWeight:FontWeight.bold
                          ))
                          )
                        ),
                      )
                    )
                  ]
                ),
              ),
            ),
          )
        ]
      )
    );
  }
}
