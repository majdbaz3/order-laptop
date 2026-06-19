class Product {
  final String name;
  final String image;
  final String specs;
  final double price;
  final int points;
  bool isFavorite;

  Product({
    required this.name,
    required this.image,
    required this.specs,
    required this.price,
    required this.points,
    this.isFavorite = false,
  });
}