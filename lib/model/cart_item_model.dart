class CartItemModel {

  final String id;
  final String image;
  final String title;
  final double price;
  final int qty;

  CartItemModel({
    required this.id,
    required this.image,
    required this.title,
    required this.price,
    this.qty = 1,
  });

  CartItemModel copyWith({
    String? id,
    String? image,
    String? title,
    double? price,
    int? qty,
  }) {
    return CartItemModel(
      id: id ?? this.id,
      image: image ?? this.image,
      title: title ?? this.title,
      price: price ?? this.price,
      qty: qty ?? this.qty,
    );
  }
}