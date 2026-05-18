import 'package:cart_app_practice/provider/cart_provider.dart';
import 'package:cart_app_practice/utils/app_colors.dart';
import 'package:cart_app_practice/utils/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../model/cart_item_model.dart';
import '../routes/routes_names.dart';

class DetailScreen extends StatelessWidget {
  final CartItemModel product;
  DetailScreen({super.key,required this.product});

  @override
  Widget build(BuildContext context) {
    final cartProvider= context.watch<CartProvider>();
    return SafeArea(
      child: Scaffold(
        /*bottomNavigationBar start here*/
        bottomNavigationBar: InkWell(
          onTap: (){
            cartProvider.addToCart(product.id,context);
          },
          child: Container(
            height: MediaQuery.of(context).size.height*0.1,
color: AppColors.primaryColor,
            child: Center(child: Text(AppStrings.addToCart,style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 17,
              color: AppColors.blackColor,
            ),),),
          ),
        ),
        /*bottomNavigationBar end here*/
        body: SingleChildScrollView(
          child: Column(children: [
            /*first portion start here*/
            Container(
              alignment: Alignment.topCenter,
              height: MediaQuery.of(context).size.height*0.4,
              decoration: BoxDecoration(
                image: DecorationImage(image: NetworkImage(product.image),fit: BoxFit.cover),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
CircleAvatar(
  backgroundColor:  Color(0xFFF5F6FA),
  child: IconButton(icon: Icon(Icons.arrow_back),
  onPressed: (){
  Navigator.pop(context);
  cartProvider.clearSearchController();
  },
),),
                    /*CartIcon start here*/
                    Padding( padding: const EdgeInsets.all(8.0), child: CircleAvatar( backgroundColor: Color(0xFFF5F6FA), child: IconButton(onPressed:(){
                      Navigator.pushNamed(context, RouteNames.cart);
                    }, icon: Stack(children: [ Align( alignment:Alignment.center, child: const Icon(Icons.shopping_cart_outlined,color: AppColors.blackColor,),),
                      Consumer<CartProvider>(builder: (context, cart, child) =>
                      cart.cartItems.length>0? Align( alignment: Alignment.topCenter, child: Padding( padding: const EdgeInsets.only(left: 12), child: CircleAvatar( radius: 8, backgroundColor:AppColors.whiteColor, child: Text(cart.cartItems.length.toString(),style: TextStyle( fontSize: 12, color: AppColors.blackColor, ),), ),
                      ),
                      )
                          :SizedBox(),),
                    ],)), ), ),
                    /*CartIcon end here*/
                ],),
              ),
            ),
            /*first portion end here*/
            /*second portion start here*/
            Padding(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                  Expanded(
                    child: Text(product.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 17,
                      color: AppColors.blackColor,
                    ),),
                  ),
                  Text("\$${product.price}",style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 17,
                    color: AppColors.blackColor,
                  ),),
                ],),
                const SizedBox(height: 10,),
                Text(AppStrings.description,style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 17,
                  color: AppColors.blackColor,
                ),),
                  const SizedBox(height: 10,),
                  Text(
                    "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.",
                    maxLines: cartProvider.isExpanded?null:3,
                    overflow: cartProvider.isExpanded?TextOverflow.visible:TextOverflow.ellipsis,
                    style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 12,
                    color: AppColors.blackColor,
                  ),),
                  GestureDetector(onTap: (){
                    cartProvider.toggleReadMore();
                  },child: Text(cartProvider.isExpanded?AppStrings.readLess:AppStrings.readMore,style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: AppColors.blackColor,
                  ),),),
              ],),

            ),
            /*second portion end here*/

          ],),
        ),
      ),
    );
  }
}
