import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_lense_2/helpers/extensions.dart';
import 'package:google_lense_2/views/screens/product_details.dart';
import 'package:google_lense_2/views/screens/trending_products.dart';

import '../../controllers/data_controller.dart';
import '../../helpers/colors.dart';

class HomeLayout extends StatelessWidget {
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
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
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
            Obx(() => buildCategories(dataController)),
            SizedBox(height: 8),
            Obx(() {
              return buildBanners(context);
            }),
            SizedBox(height: 8),
            Obx(() {
              return buildDeals(context);
            }),
            Obx(() {
              return buildOffers(context);
            }),
            Obx(() {
              return buildTrendingProducts(context);
            })
          ],
        ),
      ),
    );
  }

  Widget buildCategories(DataController dataController) {
    if (dataController.categories.isEmpty) {
      return Center(
        child: Text('No categories found!'),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(top: 12.0, left: 8.0, right: 8.0),
      child: Container(
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(8)),
        height: 90,
        child: RefreshIndicator(
          onRefresh: dataController.fetchCategories,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: dataController.categories.length,
            itemBuilder: (context, index) {
              var item = dataController.categories[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Padding(
                  padding: const EdgeInsets.only(top: 15.0),
                  child: Column(
                    children: [
                      CircleAvatar(
                        backgroundImage: NetworkImage(item['image_url'] ?? ''),
                      ),
                      Text(item['name'] ?? ''),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget buildBanners(BuildContext context) {
    var dataController = Get.put(DataController());
    return dataController.banners.isNotEmpty
        ? Container(
            height: 200,
            width: MediaQuery.of(context).size.width * 0.97,
            decoration: BoxDecoration(
                color: Colors.red, borderRadius: BorderRadius.circular(10.0)),
            child: CarouselSlider(
              items: dataController.banners.map((banners) {
                return Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10.0),
                      child: CachedNetworkImage(
                          imageUrl: banners['image_url'],
                          fit: BoxFit.cover,
                          // Use BoxFit.cover to ensure it covers the container
                          width: double.infinity,
                          // Make sure it takes full width
                          height: 200),
                    ),
                    Positioned(
                        top: 20,
                        left: 10,
                        child: Column(children: [
                          Text(banners['title'],
                              style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white)),
                          Text(banners['subtitle'],
                              style:
                                  TextStyle(fontSize: 15, color: Colors.white)),
                          SizedBox(height: 12),
                          Align(
                            alignment: Alignment.center,
                            child: GestureDetector(
                              child: Container(
                                  height: 60,
                                  width: 100,
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                          color: Colors.white, width: 3.0),
                                      borderRadius: BorderRadius.circular(5)),
                                  child: Center(
                                    child: Text(banners['call_to_action'],
                                        style: TextStyle(
                                            color: Colors.white, fontSize: 20)),
                                  )),
                            ),
                          )
                        ])),
                  ],
                );
              }).toList(),
              options: CarouselOptions(
                  height: 200,
                  autoPlay: true,
                  viewportFraction: 1.0,
                  // Ensure each slide takes up the full screen width
                  enlargeCenterPage: false,
                  // Disable page enlargement to avoid any overlap
                  aspectRatio: 16 / 9),
            ),
          )
        : SizedBox.shrink();
  }

  Widget buildDeals(BuildContext context) {
    DataController dataController = Get.put(DataController());
    return dataController.deals.isNotEmpty
        ? Column(children: [
            Container(
              height: 60,
              width: MediaQuery.of(context).size.width * 0.97,
              decoration: BoxDecoration(color: dealBoxColor),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 12.0),
                      child: Text("Deal of the Day",
                          style: TextStyle(color: Colors.white, fontSize: 16)),
                    ),
                    GestureDetector(
                      child: Container(
                          height: 30,
                          decoration: BoxDecoration(
                              border:
                                  Border.all(color: Colors.white, width: 2.0)),
                          child: Center(
                              child: Row(
                            children: [
                              Text("View All",
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 16)),
                              Icon(Icons.arrow_forward, color: Colors.white)
                            ],
                          ))),
                    )
                  ]),
            ),
            SizedBox(height: 8),
            Container(
                height: 200,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    var deals = dataController.deals[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Container(
                        child: SingleChildScrollView(
                          child: GestureDetector(
                            onTap:(){
                              context.openScreen(ProductDetails(product: deals));
                            },
                            child: Card(
                              child: Column(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: CachedNetworkImage(
                                        imageUrl: deals['image_url'],
                                        height: 124,
                                        width: 170,
                                        fit: BoxFit.cover),
                                  ),
                                  Text(deals['name'],
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold)),
                                  Text(deals['price'].toString(),
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 12,
                                      )),
                                  Text(deals['discount'],
                                      style: TextStyle(
                                        color: discountColor,
                                        fontSize: 12,
                                      )),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                  itemCount: dataController.deals.length,
                ))
          ])
        : SizedBox.shrink();
  }

  Widget buildOffers(BuildContext context) {
    DataController dataController = Get.put(DataController());

    return dataController.offers.isNotEmpty
        ? Column(
            children: [
              Card(
                child: Container(
                    height: 150,
                    width: MediaQuery.of(context).size.width * 0.97,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8)),
                    child: Row(
                      children: [
                        Image.asset(
                          'assets/images/Rectangle 56 (1).png',
                          height: 108,
                          width: 144,
                        ),
                        Column(
                          children: [
                            Text("Special Offers",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                )),
                            SizedBox(height: 8),
                            Padding(
                              padding: const EdgeInsets.only(left: 12.0),
                              child: Text(
                                  "We make sure you get the \n offer you need at best prices",
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: Colors.black,
                                  )),
                            ),
                            SizedBox(height: 8),
                            Container(
                                height: 50,
                                decoration: BoxDecoration(
                                    color: Color(0xFFF83758),
                                    borderRadius: BorderRadius.circular(8)),
                                child: Center(
                                  child: Row(children: [
                                    Text(
                                      "Visit Now",
                                      style: TextStyle(
                                          fontSize: 12, color: Colors.white),
                                    ),
                                    Icon(Icons.arrow_forward,
                                        color: Colors.white)
                                  ]),
                                ))
                          ],
                        ),
                      ],
                    )),
              ),
              Row(
                  children: dataController.offers.map((offers) {
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 4,
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.97,
                    height: 150,
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            'assets/images/Rectangle 55.png',
                            height: 108,
                            width: 144,
                          ),
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(offers['title'],
                                style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold)),
                            SizedBox(height: 8),
                            Text(offers['description'],
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                )),
                          ],
                        )
                      ],
                    ),
                  ),
                );
              }).toList())
            ],
          )
        : SizedBox.shrink();
  }

  Widget buildTrendingProducts(BuildContext context) {
    DataController dataController = Get.put(DataController());
    return dataController.trendingProducts.isNotEmpty
        ? Column(
            children: [
              Container(
                height: 60,
                width: MediaQuery.of(context).size.width * 0.97,
                decoration: BoxDecoration(color: trendingBoxColor),
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 12.0),
                        child: Column(
                          children: [
                            Text("Trending Products",
                                style: TextStyle(
                                    color: Colors.white, fontSize: 16)),
                            Row(
                              children: [
                                Icon(Icons.calendar_month_outlined,
                                    color: Colors.white),
                                Text("Last  Date 29/02/2024",
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 14)),
                              ],
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          context.openScreen(TrendingProducts());
                        },
                        child: Container(
                            height: 30,
                            decoration: BoxDecoration(
                                border:
                                    Border.all(color: Colors.white, width: 2.0),
                                borderRadius: BorderRadius.circular(8)),
                            child: Center(
                                child: Row(
                              children: [
                                Text("View All",
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 16)),
                                Icon(Icons.arrow_forward, color: Colors.white)
                              ],
                            ))),
                      )
                    ]),
              ),
              SizedBox(height: 8),
              Container(
                  height: 200,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      var trendingProducts =
                          dataController.trendingProducts[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Container(
                          child: SingleChildScrollView(
                            child: Card(
                              child: Column(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: CachedNetworkImage(
                                        imageUrl: trendingProducts['image_url'],
                                        height: 124,
                                        width: 170,
                                        fit: BoxFit.cover),
                                  ),
                                  Text(trendingProducts['name'],
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 14,
                                      )),
                                  Text(trendingProducts['price'].toString(),
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold)),
                                  Text(trendingProducts['discount'],
                                      style: TextStyle(
                                        color: discountColor,
                                        fontSize: 12,
                                      )),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                    itemCount: dataController.trendingProducts.length,
                  ))
            ],
          )
        : SizedBox.shrink();
  }
}
