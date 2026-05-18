import 'package:cart_app_practice/provider/fav_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../utils/app_colors.dart';
import '../utils/app_strings.dart';

class FavoriteScreen extends StatelessWidget {
  FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favProvider=context.watch<FavProvider>();
    final favList= favProvider.favItems.values.toList();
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
        title: Text(AppStrings.fav,style: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 17,
          color: AppColors.blackColor,
        ),),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14,vertical: 14),
        child: favList.isEmpty?Center(
          child: Text(AppStrings.favListIsEmpty,style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 17,
            color: AppColors.blackColor,
          ),),
        ):GridView.builder(
          itemCount: favList.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.57,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ), itemBuilder: (context, index) {
        final product= favList[index];
        return Column(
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
                   Align(
                  alignment:Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.all(6.0),
                    child: IconButton(onPressed: (){
                      favProvider.removeFav(product.id);
                    }, icon: Icon(Icons.favorite,color: Colors.red),),
                  ),),
              ],),
            ),
            Text(product.title,style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 11,
              color: AppColors.blackColor,
            ),),
            Text("\$${product.price}",maxLines: 1,
          overflow: TextOverflow.ellipsis,
              style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 13,
              color: AppColors.blackColor,
            ),),
          ],);
        },),
      ),
    );
  }
}
