import 'package:cart_app_practice/model/cart_item_model.dart';
import 'package:cart_app_practice/services/product_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CartProvider with ChangeNotifier{
final Map<String,CartItemModel> _cartItems={};
Map<String,CartItemModel> get cartItems=>_cartItems;
List<CartItemModel> get products=>ProductService.products;
/*addToCart start here*/
void addToCart(String productId,BuildContext context){
  final product = products.firstWhere((item) => item.id==productId,orElse: () => throw Exception("Product Not Found"),);
  final title = product.title;
  if(_cartItems.containsKey(productId)){
_cartItems.update(productId, (existingItem) => existingItem.copyWith(qty: existingItem.qty + 1,
),);
ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$title Already Added To Cart ")),);
  }
  else{
_cartItems.putIfAbsent(productId, () =>product.copyWith(qty: 1),);
ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$title Successfully Added To Cart "),),);
  }
  notifyListeners();
}
/*addToCart end here*/
bool _isExpanded= false;
bool get isExpanded=>_isExpanded;
/*toggleReadMore start here*/
void toggleReadMore(){
  _isExpanded=!_isExpanded;
  notifyListeners();
}
/*toggleReadMore end here*/
/*resetToggleReadMore start here*/
void resetToggleResetReadMore(){
  _isExpanded=false;
  notifyListeners();
}
/*resetToggleReadMore end here*/
/*increaseQuantity start here*/
void increaseQuantity(String productId){
  if(_cartItems.containsKey(productId)){
_cartItems.update(productId, (existingItem) => existingItem.copyWith(qty: existingItem.qty+1),);
  }
  notifyListeners();
}
/*increaseQuantity end here*/
/*decreaseQuantity start here*/
void decreaseQuantity(String productId){
  if(_cartItems.containsKey(productId)){
final currentItem=_cartItems[productId]!;
if(currentItem.qty>1){
  _cartItems.update(productId, (existingItem) => existingItem.copyWith(qty: existingItem.qty-1),);
}
else{
  _cartItems.remove(productId);
}
  }
  notifyListeners();
}
/*decreaseQuantity end here*/
/*removeFromCart start here*/
void removeFromCart(String productId){
  if(_cartItems.containsKey(productId)){
    _cartItems.remove(productId);
    notifyListeners();
  }
}
/*removeFromCart end here*/
/*subTotal start here*/
double get subTotal{
  return _cartItems.values.fold(0.0, (sum, item) => sum+item.price*item.qty);
}
/*subTotal end here*/
/*deliveryCharges start here*/
double get deliveryCharges=>_cartItems.isEmpty?0:10;
/*deliveryCharges end here*/
/*total start here*/
double get total=>subTotal + deliveryCharges;
/*total end here*/
final TextEditingController searchController=TextEditingController();
String _searchQuery="";
String get searchQuery=>_searchQuery;
/*setSearchQuery start here*/
  void setQuery(String value){
_searchQuery=value;
notifyListeners();
  }
  /*setSearchQuery end here*/
  /*filteredProducts start here*/
  List<CartItemModel> get filteredProducts{
    if(_searchQuery.isEmpty){
      return products;
    }
    return products.where((item){
      return item.title.toLowerCase().contains(_searchQuery.toLowerCase().trim(),);
    }).toList();
  }
  /*filteredProducts end here*/
  /*clearSearchController start here*/
  void clearSearchController(){
    searchController.clear();
    _searchQuery="";
    notifyListeners();
  }
  /*clearSearchController end here*/
@override
  void dispose() {
  searchController.dispose();
    // TODO: implement dispose
    super.dispose();
  }

}