import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:btktracuoiki/models/cartitem.dart';
import 'package:intl/intl.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});
  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();

  String formatCurrency(double price) => 
      NumberFormat.currency(locale: 'vi_VN', symbol: 'đ', decimalDigits: 0).format(price);

  // --- TIẾN HÀNH ĐẶT HÀNG ---
  Future<void> _processOrder() async {
    if (_nameController.text.isEmpty || _phoneController.text.isEmpty || _addressController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Vui lòng điền đủ thông tin")));
      return;
    }
    double total = globalCart.fold(0, (sum, item) => sum + (item.price * item.quantity));
    String itemsSummary = globalCart.map((e) => "${e.name} (x${e.quantity})").join(", ");

    final response = await http.post(
      Uri.parse("https://694aa66926e8707720662f05.mockapi.io/orders"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "customerPhone": _phoneController.text,
        "customerName": _nameController.text,
        "address": _addressController.text,
        "orderItems": itemsSummary,
        "totalPrice": formatCurrency(total),
        "status": "Chờ xác nhận",
        "orderDate": DateFormat('dd/MM/yyyy HH:mm').format(DateTime.now()),
      }),
    );

    if (response.statusCode == 201) {
      setState(() => globalCart.clear());
      Navigator.pop(context); // Đóng Dialog
      Navigator.pop(context); // Quay về Home
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Đặt hàng thành công!")));
    }
  }

  void _showOrderDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Thông tin giao hàng"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: _nameController, decoration: const InputDecoration(labelText: "Họ tên")),
            TextField(controller: _phoneController, decoration: const InputDecoration(labelText: "SĐT")),
            TextField(controller: _addressController, decoration: const InputDecoration(labelText: "Địa chỉ")),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("HỦY")),
          ElevatedButton(onPressed: _processOrder, child: const Text("XÁC NHẬN")),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double total = globalCart.fold(0, (sum, item) => sum + (item.price * item.quantity));

    return Scaffold(
      appBar: AppBar(
        title: const Text("GIỎ HÀNG"),
        // ĐÃ XOÁ PHẦN actions CHỨA NÚT ZALO TẠI ĐÂY
      ),
      body: globalCart.isEmpty
          ? const Center(child: Text("Giỏ hàng trống"))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: globalCart.length,
                    itemBuilder: (context, index) {
                      final item = globalCart[index];
                      return ListTile(
                        leading: Image.network(item.imageUrl, width: 50, errorBuilder: (c, e, s) => const Icon(Icons.image)),
                        title: Text(item.name),
                        subtitle: Row(
                          children: [
                            IconButton(
                                icon: const Icon(Icons.remove),
                                onPressed: () => setState(() {
                                      if (item.quantity > 1) item.quantity--;
                                    })),
                            Text("${item.quantity}"),
                            IconButton(
                                icon: const Icon(Icons.add),
                                onPressed: () => setState(() => item.quantity++)),
                          ],
                        ),
                        trailing: Text(
                          formatCurrency(item.price * item.quantity),
                           style: const TextStyle(
                          fontSize: 18, // Tăng kích thước ở đây (trước đó có thể là 14 hoặc 16)
                          color: Colors.green, 
                          fontWeight: FontWeight.bold, // Làm đậm lên để dễ nhìn
                        ),
                      ),
                                            );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: ElevatedButton(
                    onPressed: _showOrderDialog,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        minimumSize: const Size(double.infinity, 55),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))
                    ),
                    child: const Text("TIẾN HÀNH ĐẶT HÀNG", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                )
              ],
            ),
    );
  }
}