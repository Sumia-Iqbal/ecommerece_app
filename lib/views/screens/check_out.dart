import 'package:flutter/material.dart';
import 'package:google_lense_2/helpers/colors.dart';
import 'package:google_lense_2/helpers/extensions.dart';

import 'check_out_screen.dart';

class CheckOut extends StatelessWidget {
  final int subTotal;
  final int total;
   CheckOut({required this.total,required this.subTotal}) ;

  @override
  Widget build(BuildContext context) {
    return Container(
      height:300,
      width:double.infinity,
      padding: EdgeInsets.all(20),
      decoration:BoxDecoration(
        color:Colors.white,
        borderRadius: BorderRadius.only(
          topRight:Radius.circular(30),
          bottomLeft: Radius.circular(30)
        )
      ),
      child:Column(
        children: [
          TextFormField(
            decoration:InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide:BorderSide.none,

              ),
              contentPadding: EdgeInsets.symmetric(vertical:5,horizontal:15),
              filled: true,
              fillColor: primaryColor,
              hintText: "Enter Discount Code",
              hintStyle: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color:Colors.grey.shade700,
              ),
              suffixIcon: TextButton(onPressed: (){}, child: Text(
                "Apply",
                style:TextStyle(
                  color:myPinkColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 20
                )
              ))
            ),

          ),
          SizedBox(height:20),
          Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children:[
            Text("subTotal",
            style:TextStyle(
              color:Colors.grey,
              fontSize:16,
              fontWeight:FontWeight.bold,
            )),
            Text("$subTotal",
                style:TextStyle(
                  color:Colors.grey,
                  fontSize:16,
                  fontWeight:FontWeight.bold,
                ))
          ]),
          SizedBox(height:10),
          Divider(),
          SizedBox(height:10),
          Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,children:[
            Text("Total",
                style:TextStyle(
                  color:Colors.grey,
                  fontSize:16,
                  fontWeight:FontWeight.bold,
                )),
            Text("$total",
                style:TextStyle(

                  fontSize:18,
                  fontWeight:FontWeight.bold,
                ))
          ]),
          SizedBox(height:20),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: myPinkColor,
              minimumSize: Size(double.infinity, 55)
            ), onPressed: () { context.openScreen(CheckOutScreen(total: total,subTotal: subTotal,)); }, child: Text("Check Out",style:TextStyle(
            fontSize:16,
            fontWeight: FontWeight.bold,
            color:Colors.white
          )),
          )


        ],

      )
    );
  }
}
