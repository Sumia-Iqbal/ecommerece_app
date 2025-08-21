import 'dart:convert';
import 'dart:developer';

import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DataController extends GetxController {
  final supabase = Supabase.instance.client;

  RxList categories = <dynamic>[].obs;
  RxList banners = <dynamic>[].obs;
  RxList deals = <dynamic>[].obs;
  RxList offers = <dynamic>[].obs;
  RxList trendingProducts = <dynamic>[].obs;
  RxList trendingProducts2 = <dynamic>[].obs;
  RxList sponsers = <dynamic>[].obs;
  RxList allProducts = <dynamic>[].obs;
  RxList myCarts = <dynamic>[].obs;
  RxList newArrivals = <dynamic>[].obs;
  RxList myOrders = <dynamic>[].obs;
  var currentAddress = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
    fetchBanners();
    fetchDeals();
    fetchOffers();
    fetchTrendingProducts();
    fetchTrendingProducts2();
    fetchAllProducts();
    fetchMyCarts();
    fetchMyOrders();
  }

  Future<void> fetchCategories() async {
    try {
      var data = await supabase.from('categories').select('*');
      categories.assignAll(data);
      log('Fetched Categories: ${jsonEncode(categories)}');
    } catch (e) {
      log('Exception during fetchCategories: $e');
    }
  }

  Future<void> fetchBanners() async {
    try {
      var data = await supabase.from('banners').select('*');
      banners.assignAll(data);
      log('Fetched Banners: ${jsonEncode(banners)}');
    } catch (e) {
      log('Exception during fetchBanners: $e');
    }
  }

  Future<void> fetchDeals() async {
    try {
      var data = await supabase.from('deals').select('*');
      deals.assignAll(data);
      log('Fetched Deals: ${jsonEncode(deals)}');
    } catch (e) {
      log('Exception during fetchDeals: $e');
    }
  }

  Future<void> fetchOffers() async {
    try {
      var data = await supabase.from('offers').select('*');
      offers.assignAll(data);
      log('Fetched Offers: ${jsonEncode(offers)}');
    } catch (e) {
      log('Exception during fetchOffers: $e');
    }
  }

  Future<void> fetchTrendingProducts() async {
    try {
      var data = await supabase.from('trending_products').select('*');
      trendingProducts.assignAll(data);
      log('Fetched trendingProducts: ${jsonEncode(trendingProducts)}');
    } catch (e) {
      log('Exception during fetchTrendingProducts: $e');
    }
  }

  Future<void> fetchTrendingProducts2() async {
    try {
      var data = await supabase.from('trending_products_2').select('*');
      trendingProducts2.assignAll(data);
      log('Fetched trendingProducts2: ${jsonEncode(trendingProducts2)}');
    } catch (e) {
      log('Exception during fetchTrendingProducts2: $e');
    }
  }

  Future<void> fetchAllProducts() async {
    try {
      var data = await supabase.from('all_products').select('*');
      allProducts.assignAll(data);
      log('Fetched allProducts: ${jsonEncode(allProducts)}');
    } catch (e) {
      log('Exception during fetchAllProducts: $e');
    }
  }

  Future<void> fetchMyCarts() async {
    try {
      var data = await supabase.from('carts').select('*');
      myCarts.assignAll(data);
      log('Fetched myCarts: ${jsonEncode(myCarts)}');
    } catch (e) {
      log('Exception during fetchMyCarts: $e');
    }
  }

  Future<String> addToCart(String id, String userId,String name, int price, String imageUrl, int quantity,int shippingFee) async {
    try {
      final data = await supabase.from("carts").insert({
        'id': id,
        'user_id':userId,
        'product_name': name,
        'price': price,
        'image_url': imageUrl,
        'quantity': quantity,
        'shipping_fee':shippingFee
      });
      log('added To myCarts: ${jsonEncode(myCarts)}');
      await fetchMyCarts();
      log(jsonEncode(data));

      return 'Success';
    } catch (e) {
      log(e.toString());
      return e.toString(); // Return error message
    }
  }

  Future<String> placeOrder(String id,String userId, List<Map<String, dynamic>> products, String quantity,String address, String paymentMethod, String price, String imageUrl) async {
    try {
      // Create an object with product details (name, quantity, etc.)
      List<Map<String, dynamic>> orderProducts = [];
      for (var item in myCarts) {
        orderProducts.add({
          'product_name': item['product_name'],
          'quantity': item['quantity'],
          'image_url':item['image_url'],
          'price':item['price']
        });
      }

      final data = await supabase.from("orders").insert({
        'id':id,
        'user_id': userId,
        'products': orderProducts, // Array of product details
        'address': address,
        'payment_method': paymentMethod,
        'price': price,
        'image_url': imageUrl,
        'quantity': quantity,
        // ... other order details
      });
      log('Order placed successfully');
      log(jsonEncode(data));
      return 'Success';
    } catch (e) {
      log(e.toString());
      return e.toString(); // Return error message
    }
  }
  Future<String> updateCartQuantity(String cartId, int newQuantity) async {
    try {
      await supabase.from('carts').update({'quantity': newQuantity}).eq('id', cartId);
      log('Cart updated in database for ID $cartId with new quantity $newQuantity');
      await fetchMyCarts();
      return 'Success';
    } catch (e) {
      log('Exception during updateCartQuantity: $e');
      return e.toString();
    }
  }

  Future<String> updateAddress( int userId,String newAddress) async {
    try {
      currentAddress.value = newAddress;
      await supabase.from('orders').update({'address':newAddress}).eq('id', userId);
      log('Updated order address in database for ID $userId with new address $newAddress');
      await fetchMyCarts();
      return 'Success';
    } catch (e) {
      log('Exception during updating Address: $e');
      return e.toString();
    }
  }

  Future<void> removeMyCarts(String cartId) async {
    try {
      var data = await supabase.from('carts').delete().eq('id', cartId);
      log('Deleted myCarts: ${jsonEncode(data)}');
      await fetchMyCarts();
    } catch (e) {
      log('Exception during removeMyCarts: $e');
    }
  }
  Future<void> fetchMyOrders() async {
    try {
      var data = await supabase.from('orders').select('*');
      myOrders.assignAll(data);
      log('Fetched myOrders: ${jsonEncode(myOrders)}');
    } catch (e) {
      log('Exception during fetchMyOrders: $e');
    }
  }

}
