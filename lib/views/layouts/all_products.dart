import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_lense_2/helpers/extensions.dart';

import '../../controllers/data_controller.dart';
import '../../helpers/colors.dart';
import '../screens/product_details.dart';

class AllProducts extends StatelessWidget {
  const AllProducts({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var dataController = Get.put(DataController());
    return Scaffold(
        appBar: AppBar(
      leading: IconButton(
        onPressed: () {},
        icon: Icon(Icons.menu),
      ),
      actions: [
        Container(
          height: 40,
          width: 40,
          decoration: BoxDecoration(
            color: Colors.red,
            shape: BoxShape.circle,
            image: DecorationImage(
              image: NetworkImage(
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS-YIGV8GTRHiW_KACLMhhi9fEq2T5BDQcEyA&s',
              ),
              fit: BoxFit.fill,
            ),
          ),
        ),
      ],
    ),
        body:Column(
            children:[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(
                        Icons.search,
                        color: hintColor,
                      ),
                      suffixIcon: Icon(
                        MaterialCommunityIcons.microphone,
                        color: hintColor,
                      ),
                      enabledBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      hintText: "Search any Product",
                      hintStyle: TextStyle(color: hintColor),
                    ),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "All Featured",
                    style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 20),
                  ),
                  Row(
                    children: [
                      Center(
                        child: Row(
                          children: [
                            Text(
                              "Sort",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Icon(MaterialCommunityIcons.sort)
                          ],
                        ),
                      ),

                      SizedBox(width: 12),


                      Card(
                        child: Center(
                          child: Row(
                            children: [
                              Text(
                                "Filter",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Icon(MaterialCommunityIcons.filter)
                            ],
                          ),
                        ),
                      ),

                    ],
                  )
                ],
              ),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: ()=>dataController.fetchAllProducts(),
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
                      crossAxisSpacing: 6,
                      mainAxisSpacing: 4,

                    ),
                    itemCount: dataController.allProducts.isNotEmpty ? dataController.allProducts.length : 0,
                    itemBuilder: (context,index){
                      if (dataController.allProducts.isNotEmpty) {
                        var product = dataController.allProducts[index];
                        return
                          SingleChildScrollView(
                            child: GestureDetector(
                              onTap:()=>context.openScreen(ProductDetails(product: product)),
                              child: Card(
                                child: Column(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(7),
                                      child: CachedNetworkImage(
                                        imageUrl: product['image_url'],
                                        height: 124,
                                        width: 170,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    SizedBox(height: 5),
                                    Text(
                                      product['name'],
                                      style: TextStyle(fontSize: 14, ),
                                      maxLines: 2,
                                      softWrap: true,
                                    ),
                                    Text(
                                      product['price'].toString(),
                                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                                    ),
                                    Container(
                                      decoration:BoxDecoration(
                                        color:Colors.grey
                                      ),
                                      child: Text(product['type'],
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 15
                                          )),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );

                      } else {
                        return SizedBox.shrink();
                      }
                    },

                  ),
                ),
              )
            ]
        )
    );
  }
}
