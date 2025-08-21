

import 'package:flutter/cupertino.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';

import '../widgets/on_boarding_page.dart';

RxList<Widget> pages = [
 OnBoardingPage(
   image:'assets/images/fashion shop-rafiki 1 (1).png',
   title: 'Choose Products',
   subtitle: 'Browse through a wide variety of products, handpicked just for you! Find your favorite items quickly and conveniently. Whether it\'s fashion, electronics, or accessories, you’ll find everything you need right here',

 ),
  OnBoardingPage(
    image:'assets/images/Sales consulting-pana 1.png',
    title: 'Make Payment',
    subtitle: ' Your security is our priority. Enjoy a smooth and safe checkout experience with secure payment methods. We offer trusted payment options to ensure your transactions are always safe and seamless.',

  ),
  OnBoardingPage(
    image:'assets/images/Shopping bag-rafiki 1.png',
    title: 'Get Your Order',
    subtitle: 'Once you place your order, we ensure fast and reliable delivery right to your doorstep. Our efficient delivery system makes sure that your products arrive quickly and in perfect condition',

  ),

].obs;