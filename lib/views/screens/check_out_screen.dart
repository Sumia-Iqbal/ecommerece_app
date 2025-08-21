import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_lense_2/helpers/extensions.dart';

import '../../controllers/data_controller.dart';
import '../../helpers/colors.dart';
import 'change_address_screen.dart';

class CheckOutScreen extends StatelessWidget {
  final int total;
  final int subTotal;
  String paymentMethod = "Jazz Cash";

  CheckOutScreen({required this.

  total, required this.subTotal});

  @override
  Widget build(BuildContext context) {
    var dataController = Get.put(DataController());
    String address = dataController.currentAddress.value;

    int totalShippingFee =
        dataController.myCarts.fold(0, (previousValue, item) {
      return previousValue +
          (item['shipping_fee'] as int ??
              0); // Default to 0 if shipping_fee is nul
    });

    // Calculate order total
    int orderTotal = subTotal + totalShippingFee;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Order Review",
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product List
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: dataController.myCarts.length,
                // Change this to the number of items
                itemBuilder: (context, index) {
                  var item = dataController.myCarts[index];
                  return Card(
                    child: ListTile(
                      leading: ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child:
                              CachedNetworkImage(imageUrl: item['image_url'])),
                      title: Text(
                        item['product_name'],
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Row(
                        children: [
                          Text('shipping_fee: ',
                          style:TextStyle(
                            fontWeight: FontWeight.bold
                          )),

                          Text(item['shipping_fee'].toString()),
                        ],
                      ),
                      trailing: Text(item['price'].toString()),
                    ),
                  );
                },
              ),

              SizedBox(height: 20),

              // Promo Code Section


              SizedBox(height: 20),

              // Order Summary

              Container(

                  width: double.infinity,
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                          topRight: Radius.circular(30),
                          bottomLeft: Radius.circular(30))),
                  child: Column(
                    children: [
                      TextFormField(
                        decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: EdgeInsets.symmetric(
                                vertical: 5, horizontal: 15),
                            filled: true,
                            fillColor: primaryColor,
                            hintText: "Enter Discount Code",
                            hintStyle: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey.shade700,
                            ),
                            suffixIcon: TextButton(
                                onPressed: () {},
                                child: Text("Apply",
                                    style: TextStyle(
                                        color: myPinkColor,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 20)))),
                      ),
                      SizedBox(height: 20),
                      Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("subTotal",
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                )),
                            Text("$subTotal",
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ))
                          ]),
                      SizedBox(height: 10),
                      Divider(),
                      SizedBox(height: 10),
                      Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Shipping Fee",
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                )),
                            Text("\Rs$totalShippingFee",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ))
                          ]),
                      Divider(),
                      SizedBox(height: 10),
                      Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Total Order",
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                )),
                            Text("\Rs$orderTotal",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ))
                          ]),
                      SizedBox(height: 20),

                      // Payment Method Section
                      ListTile(
                        title: Text(
                          "Payment Method",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text("Paypal"),
                        trailing: TextButton(
                          onPressed: () {
                            // Handle change payment method
                          },
                          child: Text("Change",
                          style:TextStyle(
                            color:myPinkColor
                          )),
                        ),
                      ),

                      SizedBox(height: 10),

                      // Shipping Address Section
                      ListTile(
                        title: Text(
                          "Shipping Address",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Coding with T"),
                            Text("+92-317-8059525"),
                            Text(address.isNotEmpty?address:"")
                          ],
                        ),
                        trailing: TextButton(
                          onPressed: () {
                            context.openScreen(ChangeAddressScreen(userId: dataController.myOrders[0]['user_id']));
                            },
                          child: Text("Change",
                          style:TextStyle(color:myPinkColor)),
                        ),
                      ),
                      SizedBox(height: 20),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: myPinkColor,
                            minimumSize: Size(double.infinity, 55)),
                        onPressed: () async {
                          // 1. Prepare Product Data (Still needed)
                          List<Map<String, dynamic>> orderProducts = [];
                          int totalQuantity = 0;
                          for (var item in dataController.myCarts) {
                            int quantity = item['quantity'] as int;
                            orderProducts.add({
                              'product_name': item['product_name'],
                              'quantity': quantity,
                              'price': item['price'],
                              'image_url': item['image_url'],
                              'shipping_fee': item['shipping_fee']
                            });
                            totalQuantity += quantity;
                          }

                          // 2. Get Address and Payment Method
                          String paymentMethod = "Jazz Cash"; // Get from user input

                          // 3. Call placeOrder (Using existing 'total')
                          String result = await dataController.placeOrder(
                            dataController.myCarts[0]['id'],
                              dataController.myCarts[0]['user_id'],
                              orderProducts,
                              totalQuantity.toString(),
                              address,
                              paymentMethod,
                              total.toString(), // Use the existing 'total' value
                              dataController.myCarts[0]['image_url']
                          );

                          // 4. Handle the Result
                          if (result == 'Success') {
                            context.showSnackBar("Order placed successfully");
                            dataController.myCarts.clear(); // Clear local cart
                          } else {
                            context.showSnackBar("Error placing order: $result");
                          }
                        },                        child: Text("Place Order",
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white)),
                      )
                    ],
                  )),




            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRow(String title, String value,
      {bool isBold = false, Color? color}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: color ?? Colors.black,
          ),
        ),
      ],
    );
  }
}
