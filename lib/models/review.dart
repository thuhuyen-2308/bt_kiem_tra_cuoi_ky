class Review {
  final String id;
  final String name;
  final String content;
  final String productId;
  final String createdAt;

  Review({
    required this.id,
    required this.name,
    required this.content,
    required this.productId,
    required this.createdAt,
  });

  // Chuyển từ JSON (từ MockAPI trả về) sang đối tượng Review
  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      content: json['content'] ?? '',
      productId: json['productId'] ?? '',
      createdAt: json['createdAt'] ?? '',
    );
  }

  // Chuyển từ đối tượng Review sang JSON để gửi lên MockAPI
  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "content": content,
      "productId": productId,
    };
  }
}