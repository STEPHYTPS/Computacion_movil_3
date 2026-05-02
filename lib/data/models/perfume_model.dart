class Perfume {
  final String id;
  final String name;
  final String brand;
  final double price;
  final int stock;
  final String category;

  Perfume({
    required this.id,
    required this.name,
    required this.brand,
    required this.price,
    required this.stock,
    required this.category,
  });

  factory Perfume.fromFirestore(Map<String, dynamic> data, String id) {
    return Perfume(
      id: id,
      name: data['name'],
      brand: data['brand'],
      price: data['price'],
      stock: data['stock'],
      category: data['category'],
    );
  }
}
