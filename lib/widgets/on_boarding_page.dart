import 'package:flutter/material.dart';

class OnBoardingPage extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;

  const OnBoardingPage({ required this.image, required this.title, required this.subtitle});


  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children:[
        Image.asset(image,height:300),
        SizedBox(height:20),
        Text(title,
        style: TextStyle(fontSize:24,
        fontWeight: FontWeight.bold,
          color:Colors.black
        ),
        ),
        SizedBox(height:10),
        Text(subtitle,
       textAlign: TextAlign.center,
       style:TextStyle(
         fontSize:16,
         color:Colors.grey
       )

        )
      ]
    );
  }
}
