import 'package:cart_app_practice/provider/cart_provider.dart';
import 'package:cart_app_practice/widgets/cart_action_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../utils/app_colors.dart';
import '../utils/app_strings.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider= context.watch<CartProvider>();
    final cartList = cartProvider.cartItems.values.toList();
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor:  Color(0xFFF5F6FA),
            child: IconButton(icon: Icon(Icons.arrow_back),
              onPressed: (){
                Navigator.pop(context);
              },
            ),),
        ),
        backgroundColor: AppColors.whiteColor,
        centerTitle: true,
        title: Text(AppStrings.cart,style: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 17,
          color: AppColors.blackColor,
        ),),
      ),
      /*bottomNavigationBar start here*/
      bottomNavigationBar: cartProvider.cartItems.isEmpty?SizedBox():InkWell(
        onTap: (){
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
      body: cartList.isEmpty?Center(
        child: Text(AppStrings.cartListIsEmpty,style: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 17,
          color: AppColors.blackColor,
        ),),
      ):Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14,vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ListView.separated(
                shrinkWrap: true,
                  itemBuilder: (context, index) {
                final cartItem =cartList[index];
                return Container(
                  padding: EdgeInsets.all(12),
                  margin: EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: Color(0xFFF5F6FA),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(cartItem.image,height: 100,width: 100,fit: BoxFit.cover,),
                    ),
                    const SizedBox(width: 12,),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                        Text(cartItem.title,style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 13,
                          color: AppColors.blackColor,
                        ),),
                        const SizedBox(height: 5,),
                        Text("\$${cartItem.price} (-\$4.00 Tax)",style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 13,
                          color: AppColors.blackColor,
                        ),),
                          const SizedBox(height: 5,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(children: [
                                CartActionButton(
                                  child: Icon(Icons.keyboard_arrow_down, color: AppColors.blackColor,),
                                  onTap: (){
                                    cartProvider.decreaseQuantity(cartItem.id);
                                  },
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 5),
                                  child: Text(cartItem.qty.toString(),style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 13,
                                    color: AppColors.blackColor,
                                  ),),
                                ),
                                CartActionButton(
                                  child: Icon(Icons.keyboard_arrow_up,
                                      color: AppColors.blackColor,
                                  ),
                                  onTap: (){
                                    cartProvider.increaseQuantity(cartItem.id);
                                  },
                                ),
                              ],),
                              CartActionButton(
                                child: Icon(Icons.delete, color: AppColors.blackColor,),
                                onTap: (){
                                  cartProvider.removeFromCart(cartItem.id);
                                },
                              ),
                            ],
                          ),
                      ],),
                    ),
                  ],),
                );


              }, separatorBuilder:(context, index) => const SizedBox(width: 10,), itemCount:cartList.length),
            ),
            Text(AppStrings.orderInfo,style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 17,
              color: AppColors.blackColor,
            ),),
            Row(
              mainAxisAlignment:  MainAxisAlignment.spaceBetween,
              children: [
              Text(AppStrings.subTotal,style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 15,
                color: AppColors.blackColor,
              ),),
              Text("\$${cartProvider.subTotal}",style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 15,
                color: AppColors.blackColor,
              ),),
            ],),
            Row(
              mainAxisAlignment:  MainAxisAlignment.spaceBetween,
              children: [
                Text(AppStrings.deliveryCharges,style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                  color: AppColors.blackColor,
                ),),
                Text("\$${cartProvider.deliveryCharges}",style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                  color: AppColors.blackColor,
                ),),
              ],),
            Row(
              mainAxisAlignment:  MainAxisAlignment.spaceBetween,
              children: [
                Text(AppStrings.total,style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                  color: AppColors.blackColor,
                ),),
                Text("\$${cartProvider.total}",style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                  color: AppColors.blackColor,
                ),),
              ],),
          ],
        ),
      ),
    );
  }
}
