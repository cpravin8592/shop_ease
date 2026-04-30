class Order {
  final int id;
  final double total_amount;
  final String order_number;
  final String status;
  final String created_at;
  final List<OrderedProduct> product;

  Order({
    required this.id,
    required this.total_amount,
    required this.order_number,
    required this.status,
    required this.created_at,
    required this.product,
  });

  factory Order.fromJSON(Map<String, dynamic> json) => Order(
    id: json["id"],
    total_amount: double.parse(json["total_amount"]),
    order_number: json["order_number"],
    status: json["status"],
    created_at: json["created_at"],
    product: json["product"]
        .map<OrderedProduct>((e) => OrderedProduct.fromJSON(e))
        .toList(),
  );
}

class OrderedProduct {
  final int id;
  final String name;
  final int quantity;
  final double price;
  final String image;

  OrderedProduct({
    required this.id,
    required this.name,
    required this.quantity,
    required this.price,
    required this.image,
  });

  factory OrderedProduct.fromJSON(Map<String, dynamic> json) => OrderedProduct(
    id: json["id"],
    name: json["name"],
    quantity: json["quantity"],
    price: double.parse(json["price"]),
    image: json["image"],
  );
}
