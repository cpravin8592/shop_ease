class CartItem {
  final int id;
  final int product_id;
  final String name;
  final double price;
  final int quantity;
  final String image;

  CartItem({
    required this.id,
    required this.product_id,
    required this.name,
    required this.price,
    required this.quantity,
    required this.image,
  });

  factory CartItem.fromJSON(Map<String, dynamic> json) => CartItem(
    id: json["id"],
    product_id: json["product_id"],
    name: json["name"],
    price: double.parse(json["price"]),
    quantity: json["quantity"],
    image: json["image"],
  );
}
