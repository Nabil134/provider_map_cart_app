import 'package:cart_app_practice/provider/cart_provider.dart';
import 'package:cart_app_practice/provider/fav_provider.dart';
import 'package:cart_app_practice/routes/routes_names.dart';
import 'package:cart_app_practice/utils/app_colors.dart';
import 'package:cart_app_practice/utils/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider= context.watch<CartProvider>();
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.whiteColor,
        centerTitle: true,
        title: Text(AppStrings.appName,style: TextStyle(
fontWeight: FontWeight.w600,
          fontSize: 17,
          color: AppColors.blackColor,
        ),),
        actions: [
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
          /*FavIcon start here*/
          Padding( padding: const EdgeInsets.all(8.0), child: CircleAvatar( backgroundColor: Color(0xFFF5F6FA), child: IconButton(onPressed:(){
            Navigator.pushNamed(context, RouteNames.fav);
          }, icon: Stack(children: [ Align( alignment:Alignment.center, child: const Icon(Icons.favorite,color: AppColors.blackColor,),),
            Consumer<FavProvider>(builder: (context, fav, child) =>
            fav.favItems.length>0? Align( alignment: Alignment.topCenter, child: Padding( padding: const EdgeInsets.only(left: 12), child: CircleAvatar( radius: 8, backgroundColor:AppColors.whiteColor, child: Text(fav.favItems.length.toString(),style: TextStyle( fontSize: 12, color: AppColors.blackColor, ),), ),
            ),
            )
                :SizedBox(),),
          ],)), ), ),
          /*FavIcon end here*/
        ],
      ),
      body: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14,vertical: 14),
          child: Column(children: [
            /*first portion start here*/
Container(
  padding: EdgeInsets.symmetric(horizontal: 4),
  decoration: BoxDecoration(
    color:Color(0xFFF5F6FA),
    borderRadius: BorderRadius.circular(10),
  ),
  child: TextFormField(
    controller: cartProvider.searchController,
    onChanged:(value) => cartProvider.setQuery(value),
    decoration: InputDecoration(
        hintText: AppStrings.search,
        hintStyle: TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: 15,
          color: Color(0xFF8F959E),
        ),
        border: InputBorder.none,
        prefixIcon: Icon(Icons.search,color: Color(0xFF8F959E),),
    ),
  ),
),
            /*first portion end here*/
            const SizedBox(height: 20,),
            /*second portion start here*/
            GridView.builder(
              physics:const NeverScrollableScrollPhysics(),
              itemCount: cartProvider.filteredProducts.length,
              shrinkWrap: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.57,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ), itemBuilder: (context, index) {
                final product = cartProvider.filteredProducts[index];
return InkWell(
  onTap: (){
    Navigator.pushNamed(context, RouteNames.detail,arguments: product);
    cartProvider.resetToggleResetReadMore();
  },
  child:   Column(
    crossAxisAlignment: CrossAxisAlignment.start,

    children: [

    Container(

        height:220,

        decoration: BoxDecoration(

          color:Color(0xFFF5F6FA),

          borderRadius:BorderRadius.circular(15),

        ),

        child: Stack(children: [

  ClipRRect(

    borderRadius: BorderRadius.circular(15),

    child: Image.network(product.image,height: double.infinity,width: double.infinity,fit: BoxFit.cover,),

  ),

        Consumer<FavProvider>(builder: (context, fav, child) =>   Align(

          alignment:Alignment.topRight,

          child: IconButton(onPressed: (){
            fav.toggleFav(product.id);
          }, icon: Icon(fav.isFav(product.id)?Icons.favorite:Icons.favorite_border,color: fav.isFav(product.id)?Colors.red:Colors.white,),),),),

        ],),

    ),

    Text(product.title,
      style: TextStyle(

        fontWeight: FontWeight.w500,

        fontSize: 11,

        color: AppColors.blackColor,

    ),),

    Text("\$${product.price}",style: TextStyle(

        fontWeight: FontWeight.w600,

        fontSize: 13,

        color: AppColors.blackColor,

    ),),

  ],),
);
            },),
            /*second portion end here*/
          ],),
        ),
      ),
    );
  }
}
