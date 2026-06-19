
class Product {
  final String id;
  final String title;
  final int price;  // ← Make sure it's 'price' not something else
  final String image;
  final String description;
  final String category;

  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.image,
    required this.description,
    required this.category,
    
  });
}