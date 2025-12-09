class CartItemModel {
  final String id;
  final String title;
  final String image;
  final String price;
  int qty;

  CartItemModel({
    required this.id,
    required this.title,
    required this.image,
    required this.price,
    this.qty = 1,
  });
}
