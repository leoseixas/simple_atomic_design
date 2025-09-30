// ignore_for_file: public_member_api_docs, sort_constructors_first

class Product {
  Product({
    required this.image,
    required this.name,
    required this.description,
    required this.price,
  });

  final String image;
  final String name;
  final String description;
  final double price;

  static Product _fromMap(Map<String, dynamic> map) {
    return Product(
      image: map['image'] as String,
      name: map['name'] as String,
      description: map['description'] as String,
      price: map['price'] as double,
    );
  }

  static List<Product> fromListMap(List<Map<String, dynamic>> listMap) {
    return listMap.map((json) => _fromMap(json)).toList();
  }
}
