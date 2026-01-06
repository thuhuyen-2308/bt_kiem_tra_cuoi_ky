import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:intl/intl.dart';

class AdminOrderScreen extends StatefulWidget {
  const AdminOrderScreen({super.key});
  @override
  State<AdminOrderScreen> createState() => _AdminOrderScreenState();
}

class _AdminOrderScreenState extends State<AdminOrderScreen> {
  final _phoneController = TextEditingController();
  final _nameController = TextEditingController();
  final _addressController = TextEditingController(); // Thêm
  final _itemController = TextEditingController();
  final _priceController = TextEditingController();

  Future<void> _createOrder() async {
    final response = await http.post(
      Uri.parse("https://694aa66926e8707720662f05.mockapi.io/orders"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "customerPhone": _phoneController.text,
        "customerName": _nameController.text,
        "address": _addressController.text, // Thêm
        "orderItems": _itemController.text,
        "totalPrice": "${_priceController.text} đ",
        "status": "Đang giao hàng",
        "orderDate": DateFormat('dd/MM/yyyy HH:mm').format(DateTime.now()),
      }),
    );

    if (response.statusCode == 201) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Tạo đơn thành công!")));
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("TẠO ĐƠN CHO KHÁCH")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _phoneController, decoration: const InputDecoration(labelText: "SĐT khách")),
            TextField(controller: _nameController, decoration: const InputDecoration(labelText: "Tên khách")),
            TextField(controller: _addressController, decoration: const InputDecoration(labelText: "Địa chỉ")), // Thêm
            TextField(controller: _itemController, decoration: const InputDecoration(labelText: "Sản phẩm")),
            TextField(controller: _priceController, decoration: const InputDecoration(labelText: "Tổng tiền")),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _createOrder, child: const Text("LƯU ĐƠN HÀNG")),
          ],
        ),
      ),
    );
  }
}