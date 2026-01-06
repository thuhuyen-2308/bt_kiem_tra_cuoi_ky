class OrderModel {
  final String id;
  final String customerPhone;
  final String customerName;
  final String address;
  final String orderItems;
  final String totalPrice;
  final String status;
  final String orderDate;

  OrderModel({
    required this.id,
    required this.customerPhone,
    required this.customerName,
    required this.address,
    required this.orderItems,
    required this.totalPrice,
    required this.status,
    required this.orderDate,
  });

  // Chuyển dữ liệu từ MockAPI (JSON) về đối tượng trong App
  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] ?? '',
      customerPhone: json['customerPhone'] ?? '',
      customerName: json['customerName'] ?? '',
      address: json['addrees'] ?? '',
      orderItems: json['orderItems'] ?? '',
      totalPrice: json['totalPrice'] ?? '',
      status: json['status'] ?? 'Chờ xác nhận',
      orderDate: json['orderDate'] ?? '',
    );
  }

  // Chuyển dữ liệu từ App lên MockAPI
  Map<String, dynamic> toJson() {
    return {
      "customerPhone": customerPhone,
      "customerName": customerName,
      "address": address,
      "orderItems": orderItems,
      "totalPrice": totalPrice,
      "status": status,
      "orderDate": orderDate,
    };
  }
}