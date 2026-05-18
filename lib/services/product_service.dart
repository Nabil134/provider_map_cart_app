import '../model/cart_item_model.dart';

class ProductService{
  static List<CartItemModel> products=[
    CartItemModel(
      id: "1",
      title: "Nike Sportswear Club Fleece",
      price: 99.0,
      image:
      "https://plus.unsplash.com/premium_photo-1664392147011-2a720f214e01?w=500&auto=format&fit=crop&q=60",
    ),
    CartItemModel(
      id: "2",
      title: "Trail Running Jacket Nike Windrunner",
      price: 99.0,
      image:
      "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?q=80&w=870&auto=format&fit=crop",
    ),
    CartItemModel(
      id: "3",
      title: "Training Top",
      price: 80.0,
      image:
      "https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500&auto=format&fit=crop&q=60",
    ),
    CartItemModel(
      id: "4",
      title: "Blue Jacket",
      price: 120.0,
      image:
      "https://images.unsplash.com/photo-1624548140129-74786c5f1279?q=80&w=387&auto=format&fit=crop",
    ),
  ];
}