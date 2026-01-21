class Product {
  String name;
  String price;
  String description;
  String? imageUrl;

  Product({
    required this.name,
    required this.price,
    required this.description,
    this.imageUrl,
  });
}
