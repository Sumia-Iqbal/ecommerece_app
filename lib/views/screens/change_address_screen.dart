import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_lense_2/helpers/extensions.dart';

import '../../controllers/data_controller.dart';
import '../../helpers/colors.dart';

class ChangeAddressScreen extends StatelessWidget {
  var userId;

  ChangeAddressScreen({required this.userId});

  @override
  Widget build(BuildContext context) {
    var dataController = Get.put(DataController());
    TextEditingController controller = TextEditingController();
    return Scaffold(
        appBar: AppBar(
          backgroundColor: primaryColor,
        ),
        body: Column(
            children: [
              TextFormField(

                decoration: InputDecoration(
                    hintText: "Change your address",
                    enabledBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,

                    contentPadding: EdgeInsets.only(left: 20),
                    filled: true,
                    fillColor: Colors.white
                ),
                controller: controller,
              ),
              SizedBox(height: 20),
              Obx(() {
                return ElevatedButton(onPressed: () {
                  var newAddress = controller.text.trim();
                  dataController.updateAddress(userId, newAddress);
                  context.pop();
                }, child: Text("Change Address",
                    style: TextStyle(
                        color: trendingBoxColor
                    )
                ),);
              })
            ]
        )
    );
  }
}
