class Product {
  final String id;
  final String name;
  final double price;
  final String image;
  final String categoryId;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.categoryId,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'].toString(),
      name: json['name'],
      price: double.parse(json['price']),
      image: json['image'],
      categoryId: json['category_id'].toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'price': price.toStringAsFixed(2),
    'image': image,
    'categoryId': categoryId,
  };
}
