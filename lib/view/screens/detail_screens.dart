import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:btktracuoiki/models/product.dart';
import 'package:btktracuoiki/models/review.dart'; 
import 'package:btktracuoiki/models/cartitem.dart';

class DetailScreen extends StatefulWidget {
  final Product product;
  const DetailScreen({super.key, required this.product});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final String apiUrl = "https://694aa66926e8707720662f05.mockapi.io/reviews"; 
  final _nameController = TextEditingController();
  final _commentController = TextEditingController();
  List<Review> reviews = []; 
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchReviews();
  }

  // HÀM LẤY BÌNH LUẬN
  Future<void> _fetchReviews() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        final List<dynamic> allData = json.decode(response.body);
        setState(() {
          reviews = allData
              .map((item) => Review.fromJson(item))
              // Đảm bảo so sánh chuỗi ID chính xác
              .where((r) => r.productId.toString() == widget.product.id.toString())
              .toList().reversed.toList(); // Đưa bình luận mới lên đầu
          isLoading = false;
        });
      } else {
        setState(() => isLoading = false);
      }
    } catch (e) {
      setState(() => isLoading = false);
    }
  }

  // HÀM GỬI BÌNH LUẬN
  Future<void> _submitReview() async {
    if (_nameController.text.isEmpty || _commentController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Vui lòng nhập đủ thông tin!")));
      return;
    }

    final response = await http.post(
      Uri.parse(apiUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "name": _nameController.text,
        "content": _commentController.text,
        "productId": widget.product.id,
        "createdAt": DateTime.now().toIso8601String(),
      }),
    );

    if (response.statusCode == 201) {
      _nameController.clear();
      _commentController.clear();
      _fetchReviews(); // GỌI LẠI HÀM NÀY ĐỂ HIỆN CMT NGAY
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Đã gửi đánh giá!")));
    }
  }

  void _launchZalo() async {
    final Uri url = Uri.parse("https://zalo.me/0799487338"); 
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Lỗi mở Zalo")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Chi tiết sản phẩm")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(widget.product.imageUrl, height: 250, width: double.infinity, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.product.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  Text(NumberFormat.currency(locale: 'vi_VN', symbol: 'đ').format(widget.product.price), 
                      style: const TextStyle(fontSize: 20, color: Colors.red, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 15),
                  
                  Row(
                    children: [
                      Expanded(child: ElevatedButton.icon(onPressed: () {
                        globalCart.add(CartItem(id: widget.product.id, name: widget.product.name, price: widget.product.price, imageUrl: widget.product.imageUrl));
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Đã thêm vào giỏ")));
                      }, icon: const Icon(Icons.add_shopping_cart), label: const Text("GIỎ HÀNG"), style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white))),
                      const SizedBox(width: 10),
                      Expanded(child: ElevatedButton.icon(onPressed: _launchZalo, icon: const Icon(Icons.chat), label: const Text("ZALO"), style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, foregroundColor: Colors.white))),
                    ],
                  ),
                  
                  const Divider(height: 40),
                  const Text("Đánh giá sản phẩm", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  TextField(controller: _nameController, decoration: const InputDecoration(labelText: "Tên của bạn", border: OutlineInputBorder())),
                  const SizedBox(height: 10),
                  TextField(controller: _commentController, decoration: const InputDecoration(labelText: "Nội dung bình luận", border: OutlineInputBorder())),
                  const SizedBox(height: 15),
                  
                  // NÚT GỬI ĐƯA RA GIỮA
                  Center(
                    child: ElevatedButton(
                      onPressed: _submitReview, 
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white
                      ),
                      child: const Text("GỬI ĐÁNH GIÁ"),
                    ),
                  ),

                  const SizedBox(height: 25),
                  isLoading 
                    ? const Center(child: CircularProgressIndicator()) 
                    : reviews.isEmpty 
                      ? const Center(child: Text("Chưa có bình luận nào."))
                      : Column(
                          children: reviews.map((r) => Card(
                            margin: const EdgeInsets.only(bottom: 10),
                            child: ListTile(
                              leading: const CircleAvatar(child: Icon(Icons.person)),
                              title: Text(r.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                              subtitle: Text(r.content),
                            ),
                          )).toList(),
                        ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}