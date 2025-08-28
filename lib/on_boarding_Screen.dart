import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intro_screen_onboarding_flutter/intro_app.dart';
import 'package:intro_screen_onboarding_flutter/introscreenonboarding.dart';

import 'front_page/bottom_navigation_screen.dart';

class Onboarding extends StatelessWidget {
  List<Introduction> list = [
    Introduction(
        imageUrl: "assets/icons/s.png",
        title: "SHOPERTINO",
        subTitle: "Welcome to Shopertino ! "),
    Introduction(
        imageUrl: "assets/images/bag.png",
        title: "SHOPPING BAG",
        subTitle: "Add products to your shopping cart , and purchase them later "),
    Introduction(
        imageUrl: "assets/images/search.png",
        title: "QUICK SEARCH",
        subTitle: "Quickly search for the product you want !!"),
    Introduction(
        imageUrl: "assets/images/wishlist.png",
        title: "WISHLIST",
        subTitle: "Build a wishlist of your favorite product to buy them later"),
    Introduction(
        imageUrl: "assets/images/credit.png",
        title: "   STRIPE PAYMENT",
        subTitle: "        We support all payment options !" "  Thanks to stripe"),
    Introduction(
        imageUrl: "assets/images/pay.png",
        title: "APPLE PAY",
        subTitle: "    Pay with a single click with Apple Pay"),
  ];

  @override
  @override
  Widget build(BuildContext context) {
    return Container(

      child: IntroScreenOnboarding(
        backgroudColor: Colors.transparent, // Set to transparent
        foregroundColor: Colors.black87,
        introductionList: list,
        onTapSkipButton: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => BottomNavigation()),
        ),
        skipTextStyle: TextStyle(
          color: Colors.blueGrey,
          fontSize: 20,
        ),
      ),
    );
  }
}