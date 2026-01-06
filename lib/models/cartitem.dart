class CartItem {
  final String id;
  final String name;
  final double price;
  final String imageUrl;
  int quantity;

  CartItem({
    required this.id, 
    required this.name, 
    required this.price, 
    required this.imageUrl,
    this.quantity = 1
  });
}

// Danh sách giỏ hàng toàn cục để dùng chung cho toàn bộ App
List<CartItem> globalCart = [];