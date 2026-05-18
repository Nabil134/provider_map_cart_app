import 'package:cart_app_practice/model/cart_item_model.dart';
import 'package:cart_app_practice/screens/cart_screen.dart';
import 'package:cart_app_practice/screens/detail_screen.dart';
import 'package:cart_app_practice/screens/favorite_screen.dart';
import 'package:cart_app_practice/screens/home_screen.dart';
import 'package:cart_app_practice/routes/routes_names.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppRoutes{
  static Route<dynamic> generateRoute(RouteSettings settings){
    switch(settings.name){
      case RouteNames.home:
        return MaterialPageRoute(builder: (context) => const HomeScreen(),);
      case RouteNames.detail:
        final product=settings.arguments as CartItemModel;
        return MaterialPageRoute(builder: (context) => DetailScreen(
          product: product,
        ),);
      case RouteNames.cart:
        return MaterialPageRoute(builder: (context) => const CartScreen(),);
      case RouteNames.fav:
        return MaterialPageRoute(builder: (context) =>  FavoriteScreen(),);
      default:
        return MaterialPageRoute(builder: (context) => Scaffold(body: Center(child: Text("No Routes Found"),),),);
    }
  }
}