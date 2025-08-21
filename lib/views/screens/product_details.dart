import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_lense_2/helpers/extensions.dart';

import '../../controllers/data_controller.dart';
import '../../helpers/colors.dart';

class ProductDetails extends StatelessWidget {
  Map<String, dynamic> product;

  ProductDetails({required this.product});

  @override
  Widget build(BuildContext context) {
    DataController dataController = Get.put(DataController());
    RxInt quantity = 1.obs;
    double screenWidth = MediaQuery
        .of(context)
        .size
        .width;
    return Scaffold(
      bottomSheet:
      Container(
          height: 80,
          width: screenWidth * 0.90,
          decoration: BoxDecoration(
              color: myPinkColor,
              borderRadius: BorderRadius.circular(15)
          ),
          child:

          Row(
              children: [
                Obx(() {
                  return Container(
                    margin: EdgeInsets.only(left: 8.0),
                    decoration: BoxDecoration(
                        border: Border.all(
                            color: Colors.white,
                            width: 1
                        ),
                        borderRadius: BorderRadius.circular(15)
                    ),
                    child: Row(
                      children: [
                        IconButton(onPressed: () {
                          if (quantity.value > 1) {
                            quantity.value -= 1;
                          }
                        }, icon: Icon(Icons.minimize_rounded,
                            color: Colors.white
                        ),
                        ),
                        Text('${quantity.value}',
                            style: TextStyle(
                                fontWeight: FontWeight.bold
                            )
                        ),
                        IconButton(onPressed: () {
                          quantity.value += 1;
                        }, icon: Icon(Icons.add,
                          color: Colors.white,
                        ),
                        )

                      ],
                    ),
                  );
                }),
                SizedBox(width: 80),
                GestureDetector(
                  onTap: () {
                    dataController.addToCart(
                        product['id'],
                        product['user_id'],
                        product['name'], product['price'],
                        product['image_url'],
                        quantity.value,
                        product['shipping_fee']
                    );
                    context.showSnackBar(
                        "Added to Cart successfully");
                  }
                  ,
                  child: Container(
                      height: 50,
                      width: 100,
                      decoration: BoxDecoration(
                          color: trendingBoxColor,
                          borderRadius: BorderRadius.circular(15)
                      ),
                      child: Center(child: Text("Add To Cart",
                          style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.bold
                          )))
                  ),
                ),
                SizedBox(width: 5),
                GestureDetector(
                  onTap: () {


                  },
                  child: Container(
                      height: 50,
                      width: 100,
                      decoration: BoxDecoration(
                          color: trendingBoxColor,
                          borderRadius: BorderRadius.circular(15)
                      ),
                      child: Center(child: Text("Place Order",
                          style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.bold
                          )))
                  ),
                )
              ]
          ),
        ),
      body: Column(children: [
        Container(
            height: 460,
            decoration: BoxDecoration(
              color: trendingBoxColor,
              borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(15),
                  bottomRight: Radius.circular(15),
                  topRight: Radius.circular(12),
                  topLeft: Radius.circular(12)),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: CachedNetworkImage(imageUrl: product['image_url'],
                fit: BoxFit.cover,
              ),
            )


        ),

        Expanded(
          child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: trendingBoxColor,

              ),
              child: SingleChildScrollView(
                child: Column(
                
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 10.0),
                        child: Text(product['name'],
                            style: GoogleFonts.roboto(
                                color: Colors.white,
                                fontSize: 35,
                                fontWeight: FontWeight.bold
                            )
                        ),
                      ),
                      SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.only(left: 15.0),
                        child: Text('PRICE',
                            style: GoogleFonts.roboto(
                              color: myblurColor,
                              fontSize: 30,
                
                            )),
                      ),
                
                      Padding(
                        padding: const EdgeInsets.only(left: 15.0),
                        child: Text(product['price'].toString(),
                            style: GoogleFonts.roboto(
                                color: Colors.black,
                                fontSize: 30,
                                fontWeight: FontWeight.bold
                
                            )),
                      ),
                      SizedBox(height: 15,),
                      Padding(
                        padding: const EdgeInsets.only(left: 15.0),
                        child: Text("About",
                            style: GoogleFonts.poppins(
                                color: myblurColor,
                                fontSize: 30
                            )),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 15.0),
                        child: Text(product['about'],
                            style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 17
                            )),
                      ),
                      SizedBox(height: 50),

                
                    ]
                ),
              )
          ),
        ),


      ]),
    );
  }
}
