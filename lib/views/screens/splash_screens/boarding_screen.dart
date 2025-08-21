import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_lense_2/data/pages.dart';
import 'package:google_lense_2/helpers/colors.dart';
import 'package:google_lense_2/helpers/extensions.dart';

import '../starting_screens/login_screen.dart';

class BoardingScreen extends StatelessWidget {
  const BoardingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final PageController controller = PageController();
    RxInt currentPage = 0.obs;
    return Scaffold(
      body: Obx(() {
        return Column(
          children: [
            Expanded(
              child: PageView(
                  controller: controller,
                  onPageChanged: (index) {
                    currentPage.value = index;
                  },
                  children: pages.value),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 30.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(pages.length, (index) {
                  return Container(
                      margin: EdgeInsets.all(5),
                      width: currentPage == index ? 30 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: Colors.black));
                }),
              ),
            ),
            SizedBox(height: 20),
            TextButton(
              onPressed: () {
                currentPage < pages.length - 1
                    ? controller.nextPage(
                        duration: Duration(milliseconds: 300),
                        curve: Curves.easeIn)
                    : context.openScreen(LoginScreen());
              },
              child: currentPage == pages.length - 1
                  ? Text("Get Started",
                      style: TextStyle(
                          color: myPinkColor, fontWeight: FontWeight.bold))
                  : Text("Next",
                      style: TextStyle(
                          color: myPinkColor, fontWeight: FontWeight.bold)),
            )
          ],
        );
      }),
    );
  }
}
