import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_lense_2/helpers/extensions.dart';

import '../../controllers/data_controller.dart';
import '../../helpers/colors.dart';
import '../screens/check_out.dart';
import '../screens/check_out_screen.dart';

class MyCart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    DataController dataController = Get.put(DataController());
    return Scaffold(

      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  IconButton(
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white,
                      padding: EdgeInsets.all(15),
                    ),
                    onPressed: () {
                      context.pop();
                    },
                    icon: Icon(Icons.arrow_back_ios),
                  ),
                  SizedBox(width: 15),
                  Text(
                    "My Cart",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 25,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Obx(() {
                return ListView.builder(
                  shrinkWrap: true,
                  itemCount: dataController.myCarts.length,
                  itemBuilder: (context, index) {
                    var myCart = dataController.myCarts[index];
                    // Make sure to initialize RxInt here
                    RxInt quantity = (myCart['quantity'] as int).obs;

                    return Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Container(
                            padding: EdgeInsets.all(20),
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  height: 80,
                                  width: 80,
                                  decoration: BoxDecoration(
                                    color: Colors.grey,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(20),
                                    child: CachedNetworkImage(
                                      imageUrl: myCart['image_url'],
                                      height: 80,
                                      width: 80,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10),
                                Column(
                                  children: [
                                    Text(
                                      myCart['product_name'],
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    SizedBox(height: 5),
                                    Text(
                                      "Home Appliances",
                                      style: TextStyle(
                                        color: Colors.grey.shade400,
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      myCart['price'].toString(),
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          top: 35,
                          right: 35,
                          child: Column(
                            children: [
                              IconButton(
                                onPressed: () {
                                  dataController.removeMyCarts(myCart['id']);

                                },
                                icon: Icon(Icons.delete, color: Colors.red),
                              ),
                              SizedBox(height: 10),
                              Container(
                                height: 40,
                                decoration: BoxDecoration(
                                  color: primaryColor,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: Colors.black,
                                    width: 2,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    IconButton(
                                      onPressed: () {
                                        quantity.value++;
                                        dataController.updateCartQuantity(
                                          myCart['id'],
                                          quantity.value,
                                        );
                                      },
                                      icon: Icon(Icons.add),
                                    ),
                                    Text(
                                      quantity.value.toString(),
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    IconButton(
                                      onPressed: () {
                                        if (quantity.value > 1) {
                                          quantity.value--;
                                          dataController.updateCartQuantity(
                                            myCart['id'],
                                            quantity.value,
                                          );
                                        }
                                      },
                                      icon: Icon(Icons.remove),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                );
              }),
            ),
            Obx(() {
              // Calculate subtotal
              int subTotal = dataController.myCarts.fold(0, (sum, item) {
                return sum + ((item['price'] as int) * (item['quantity'] as int));
              });


              int total = subTotal;
              return
                Container(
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
                        ), onPressed: () { context.openScreen(CheckOutScreen(total:total,subTotal: subTotal,)); }, child: Text("Check Out",style:TextStyle(
                          fontSize:16,
                          fontWeight: FontWeight.bold,
                          color:Colors.white
                      )),
                      )


                    ],

                  )
              );
            }),
          ],
        ),
      ),
    );
  }
}
