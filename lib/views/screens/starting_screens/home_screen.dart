import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';
import 'package:get/get.dart';
import 'package:google_lense_2/views/layouts/all_products.dart';
import 'package:google_lense_2/views/layouts/home_layout.dart';
import 'package:google_lense_2/views/layouts/search_screen.dart';
import 'package:google_lense_2/views/screens/trending_products.dart';

import '../../../helpers/colors.dart';
import '../../layouts/my_cart.dart';
import '../../layouts/setting_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var pageIndex = 0.obs;
    return Scaffold(
      backgroundColor: Color(0xFFF9F9F9),

      bottomNavigationBar: getTabs(pageIndex),
      floatingActionButton: FloatingActionButton(onPressed: () {
        pageIndex.value = 4;
      },
        child: Icon(MaterialCommunityIcons.cart),
        shape: CircleBorder(),
        backgroundColor: myPinkColor,

      ),
      floatingActionButtonLocation: FloatingActionButtonLocation
          .miniCenterDocked,
      body: Obx(() {
        return IndexedStack(
            index: pageIndex.value,
            children: [
              HomeLayout(),
              AllProducts(),
              SearchScreen(),
              SettingScreen(),
              MyCart()
            ]
        );
      }),
    );
  }

  Widget getTabs(RxInt pageIndex) {
    List<IconData> iconData = [
      MaterialCommunityIcons.home_outline,
      MaterialCommunityIcons.heart,
      Icons.search,

      Icons.settings_outlined
    ];
    return Obx(() {
      return AnimatedBottomNavigationBar(
        icons: iconData,

        activeColor: myPinkColor,
        inactiveColor: Colors.black.withOpacity(0.5),
        splashColor: myPinkColor,
        gapLocation: GapLocation.center,
        notchSmoothness: NotchSmoothness.softEdge,
        leftCornerRadius: 10,
        rightCornerRadius: 10,
        activeIndex: pageIndex.value,
        onTap: (index) {
          pageIndex.value = index;
        },);
    });
  }
}
