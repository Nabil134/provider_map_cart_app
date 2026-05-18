import 'package:cart_app_practice/model/cart_item_model.dart';
import 'package:cart_app_practice/services/product_service.dart';
import 'package:flutter/foundation.dart';

class FavProvider with ChangeNotifier{
  final Map<String,CartItemModel> _favItems={};
  Map<String,CartItemModel> get favItems =>_favItems;
  List<CartItemModel> get products=>ProductService.products;
  /*toggleFav start here*/
void toggleFav(String productId){
  if(_favItems.containsKey(productId)){
    _favItems.remove(productId);
  }
else{
  final product = products.firstWhere((item) => item.id==productId);
  _favItems.putIfAbsent(productId, () => product);
  }
notifyListeners();
}
/*toggleFav end here*/
/*removeFav start here*/
void removeFav(String productId){
_favItems.remove(productId);
notifyListeners();
}
/*removeFav end here*/
/*isFav start here*/
bool isFav(String productId)=>_favItems.containsKey(productId);
/*isFav end here*/
}