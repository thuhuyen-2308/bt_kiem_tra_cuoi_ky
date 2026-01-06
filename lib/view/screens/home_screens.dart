/*import 'package:btktracuoiki/data/mock_data.dart';
import 'package:btktracuoiki/view/screens/cart_screens.dart';
import 'package:btktracuoiki/view/screens/order_screens.dart';
import 'package:btktracuoiki/view/widgets/product_card.dart';
import 'package:flutter/material.dart';
import 'package:btktracuoiki/models/cartitem.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    final allProducts = MockData.getMockProducts();
    final filtered = allProducts.where((p) => 
      p.name.toLowerCase().contains(searchQuery.toLowerCase())).toList();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("HERBAL GARDEN", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          actions: [
            // THAY THẾ ICON CŨ THÀNH NÚT CHỮ "THEO DÕI ĐƠN"
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: TextButton.icon(
                onPressed: () => Navigator.push(
                  context, 
                  MaterialPageRoute(builder: (context) => const OrderTrackingScreen())
                ),
                icon: const Icon(Icons.local_shipping, size: 18, color: Colors.black), // Icon xe giao hàng nhỏ
                label: const Text(
                  "Theo dõi đơn", 
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)
                ),
                style: TextButton.styleFrom(
                  backgroundColor: Colors.black.withOpacity(0.2), // Nền mờ nhẹ cho chuyên nghiệp
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),
              ),
            ),
            
            // NÚT GIỎ HÀNG (Giữ nguyên)
            Stack(
              alignment: Alignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.shopping_cart),
                  onPressed: () => Navigator.push(
                    context, MaterialPageRoute(builder: (context) => const CartScreen())
                  ).then((value) => setState(() {})),
                ),
                if (globalCart.isNotEmpty)
                  Positioned(
                    right: 5, top: 10,
                    child: CircleAvatar(
                      radius: 7, backgroundColor: Colors.red,
                      child: Text(
                        globalCart.length.toString(), 
                        style: const TextStyle(fontSize: 9, color: Colors.white)
                      ),
                    ),
                  )
              ],
            ),
            const SizedBox(width: 5),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(110),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Tìm kiếm cây hoặc vật tư...",
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      filled: true, fillColor: Colors.white,
                    ),
                    onChanged: (val) => setState(() => searchQuery = val),
                  ),
                ),
                const TabBar(tabs: [Tab(text: "CÂY CẢNH"), Tab(text: "VẬT TƯ")]),
              ],
            ),
          ),
        ),
        body: TabBarView(
          children: [
            _buildGrid(filtered.where((p) => p.category == "Cây Cảnh").toList()),
            _buildGrid(filtered.where((p) => p.category == "Vật Tư").toList()),
          ],
        ),
      ),
    );
  }

  Widget _buildGrid(List<dynamic> items) {
    return GridView.builder(
      padding: const EdgeInsets.all(15),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, childAspectRatio: 0.7, crossAxisSpacing: 15, mainAxisSpacing: 15,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) => ProductCard(product: items[index]),
    );
  }
}
*/

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:btktracuoiki/models/product.dart';
import 'package:btktracuoiki/view/widgets/product_card.dart';
import 'package:btktracuoiki/view/screens/cart_screens.dart';
import 'package:btktracuoiki/view/screens/order_screens.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String searchQuery = "";
  List<Product> apiProducts = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchProducts(); // Gọi API ngay khi mở app
  }

  Future<void> fetchProducts() async {
  const String apiKey = "54061634-31227e32569043ee60b54683f"; // Key của bạn
  
  // 1. Đường dẫn lấy hình Cây cảnh
  final urlPlants = Uri.parse("https://pixabay.com/api/?key=$apiKey&q=potted+plant&image_type=photo&per_page=15");
  
  // 2. Đường dẫn lấy hình Vật tư (dùng từ khóa gardening tools, flower pot)
  final urlTools = Uri.parse("https://pixabay.com/api/?key=$apiKey&q=gardening+tools&image_type=photo&per_page=15");

  try {
    // Gọi cả 2 API cùng lúc
    final responses = await Future.wait([
      http.get(urlPlants),
      http.get(urlTools),
    ]);

    if (responses[0].statusCode == 200 && responses[1].statusCode == 200) {
      final dataPlants = json.decode(responses[0].body)['hits'] as List;
      final dataTools = json.decode(responses[1].body)['hits'] as List;

      setState(() {
        // Chuyển dữ liệu từ API Cây cảnh
        List<Product> plants = dataPlants.map((item) {
          return Product(
            id: "plant_${item['id']}",
            name: "Cây ${item['tags'].toString().split(',')[0]}".toUpperCase(),
            category: "Cây Cảnh",
            price: (item['likes'] as int) * 500.0 + 50000,
            imageUrl: item['webformatURL'],
            description: "Cây cảnh trang trí đẹp mắt.",
          );
        }).toList();

        // Chuyển dữ liệu từ API Vật tư
        List<Product> tools = dataTools.map((item) {
          return Product(
            id: "tool_${item['id']}",
            name: "Vật tư ${item['tags'].toString().split(',')[0]}".toUpperCase(),
            category: "Vật Tư",
            price: (item['views'] as int) * 2.0 + 15000,
            imageUrl: item['webformatURL'],
            description: "Dụng cụ hỗ trợ chăm sóc cây cảnh chuyên nghiệp.",
          );
        }).toList();

        // Gộp cả 2 danh sách lại
        apiProducts = [...plants, ...tools];
        isLoading = false;
      });
    }
  } catch (e) {
    print("Lỗi: $e");
    setState(() => isLoading = false);
  }
}

  @override
  Widget build(BuildContext context) {
    // Lọc danh sách dựa trên ô tìm kiếm
    final filtered = apiProducts.where((p) => 
      p.name.toLowerCase().contains(searchQuery.toLowerCase())).toList();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("HERBAL GARDEN", style: TextStyle(fontWeight: FontWeight.bold)),
          actions: [
            TextButton.icon(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const OrderTrackingScreen())),
              icon: const Icon(Icons.local_shipping, color: Colors.green),
              label: const Text("ĐƠN HÀNG", style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
            ),
            IconButton(
              icon: const Icon(Icons.shopping_cart, color: Colors.green),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const CartScreen())),
            ),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(110),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Tìm kiếm cây hoặc vật tư...",
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      filled: true, fillColor: Colors.white,
                    ),
                    onChanged: (val) => setState(() => searchQuery = val),
                  ),
                ),
                const TabBar(tabs: [Tab(text: "CÂY CẢNH"), Tab(text: "VẬT TƯ")]),
              ],
            ),
          ),
        ),
        body: isLoading 
          ? const Center(child: CircularProgressIndicator()) // Hiển thị khi đang tải
          : TabBarView(
              children: [
                _buildGrid(filtered.where((p) => p.category == "Cây Cảnh").toList()),
                _buildGrid(filtered.where((p) => p.category == "Vật Tư").toList()),
              ],
            ),
      ),
    );
  }

  Widget _buildGrid(List<Product> items) {
    if (items.isEmpty) return const Center(child: Text("Không có sản phẩm nào."));
    return GridView.builder(
      padding: const EdgeInsets.all(15),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, childAspectRatio: 0.7, crossAxisSpacing: 15, mainAxisSpacing: 15,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) => ProductCard(product: items[index]),
    );
  }
}


