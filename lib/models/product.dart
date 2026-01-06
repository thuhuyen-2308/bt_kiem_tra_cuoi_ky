class Product {
  final String id; 
  final String name;
  final String category;
  final double price;
  final double? oldPrice;
  final String imageUrl;
  final String description;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    this.oldPrice,
    required this.imageUrl,
    required this.description,
  });

  // Thêm hàm này để chuyển dữ liệu từ API thành Object Product
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      category: json['category'] ?? 'Cây Cảnh',
      price: double.tryParse(json['price'].toString()) ?? 0.0,
      oldPrice: json['oldPrice'] != null ? double.tryParse(json['oldPrice'].toString()) : null,
      imageUrl: json['imageUrl'] ?? 'https://via.placeholder.com/150',
      description: json['description'] ?? '',
    );
  }
}