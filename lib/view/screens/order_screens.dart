import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:btktracuoiki/models/order.dart';

class OrderTrackingScreen extends StatefulWidget {
  const OrderTrackingScreen({super.key});
  @override
  State<OrderTrackingScreen> createState() => _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends State<OrderTrackingScreen> {
  final _phoneController = TextEditingController();
  List<OrderModel> myOrders = [];
  bool isLoading = false;

  Future<void> _searchOrders() async {
    if (_phoneController.text.isEmpty) return;
    setState(() => isLoading = true);

    try {
      final response = await http.get(Uri.parse("https://694aa66926e8707720662f05.mockapi.io/orders"));
      if (response.statusCode == 200) {
        List<dynamic> allData = json.decode(response.body);
        setState(() {
          myOrders = allData
              .map((json) => OrderModel.fromJson(json))
              .where((o) => o.customerPhone == _phoneController.text)
              .toList();
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("TRA CỨU ĐƠN HÀNG")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _phoneController,
              decoration: InputDecoration(
                hintText: "Nhập số điện thoại để tra cứu...",
                suffixIcon: IconButton(icon: const Icon(Icons.search), onPressed: _searchOrders),
                border: const OutlineInputBorder(),
              ),
              keyboardType: TextInputType.phone,
            ),
          ),
          Expanded(
            child: isLoading 
              ? const Center(child: CircularProgressIndicator())
              : myOrders.isEmpty
                ? const Center(child: Text("Không tìm thấy đơn hàng nào"))
                : ListView.builder(
                    itemCount: myOrders.length,
                    itemBuilder: (context, index) {
                      final order = myOrders[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                        child: ListTile(
                          title: Text("Đơn hàng: ${order.orderItems}", style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Khách: ${order.customerName}"),
                              Text("Địa chỉ: ${order.address}", style: const TextStyle(color: Colors.blueGrey)), // Hiển thị địa chỉ
                              Text("Tổng tiền: ${order.totalPrice}", style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                              Text("Trạng thái: ${order.status}"),
                            ],
                          ),
                          isThreeLine: true,
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}