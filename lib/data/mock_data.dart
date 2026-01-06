import '../models/product.dart';

class MockData {
  static List<Product> getMockProducts() {
    return [
      // ================= DANH MỤC: CÂY CẢNH =================
      Product(
        id: "1",
        name: "Cây Hạnh Phúc",
        category: "Cây Cảnh",
        price: 450000,
        oldPrice: 550000,
        imageUrl: "assets/phat_tai.jpg", 
        description: '''Cây Hạnh Phúc mang ý nghĩa phong thủy tốt lành, tượng trưng cho sự gắn kết, niềm vui và sự viên mãn trong gia đình.

✨ Đặc điểm: Lá cây xanh mướt, mọc sum suê thành từng tán lá dày, mang lại cảm giác đầy sức sống.
🌿 Công dụng: Khả năng thanh lọc không khí, loại bỏ độc tố, tạo không gian thư giãn cho phòng khách hoặc văn phòng.
💧 Chăm sóc: Tưới nước định kỳ 2 lần/tuần, đặt cây ở nơi có ánh sáng tán xạ, tránh nắng gắt trực tiếp.''',
      ),
      Product(
        id: "2",
        name: "Cây Lưỡi Hổ",
        category: "Cây Cảnh",
        price: 180000,
        imageUrl: "assets/luoi_ho.jpg",
        description: '''Được mệnh danh là "máy lọc không khí" tự nhiên hoạt động bền bỉ nhất, đặc biệt tốt cho phòng ngủ.

✨ Đặc điểm: Thân lá cứng cáp, vươn thẳng với hoa văn vằn hổ độc đáo và viền vàng sang trọng.
🌿 Ý nghĩa: Tượng trưng cho sức mạnh, sự quyết đoán và khả năng xua đuổi điều không may.
💧 Chăm sóc: Là loài cây "bất tử", chỉ cần tưới nước 10-15 ngày/lần. Rất phù hợp cho người bận rộn.''',
      ),
      Product(
        id: "3",
        name: "Cây Bàng Singapo",
        category: "Cây Cảnh",
        price: 180000,
        imageUrl: "assets/bang_singapore.jpg",
        description: '''Biểu tượng của vẻ đẹp hiện đại và sang trọng, thường được xuất hiện trong các thiết kế nội thất tối giản.

✨ Đặc điểm: Lá to, tròn, xanh đậm và có gân lá rõ nét. Thân cây thẳng tắp tạo vẻ thanh lịch.
🌿 Ý nghĩa: Mang lại năng lượng tích cực, tài lộc và sự chính trực cho gia chủ.
💧 Chăm sóc: Thích hợp môi trường trong nhà, cần lau lá thường xuyên để cây quang hợp tốt nhất.''',
      ),
      Product(
        id: "4",
        name: "Cây Xoài Cảnh",
        category: "Cây Cảnh",
        price: 180000,
        imageUrl: "assets/cay_xoai.jpg",
        description: '''Mang hơi thở của miệt vườn vào không gian sống với giống xoài bonsai độc đáo.

✨ Đặc điểm: Thân cây được uốn nắn nghệ thuật, lá xanh thẫm và có thể cho quả nhỏ xinh ngay trong chậu.
🌿 Ý nghĩa: Tượng trưng cho sự ấm no, đủ đầy và sự sinh sôi nảy nở.
💧 Chăm sóc: Cần nhiều ánh sáng tự nhiên và bón phân hữu cơ định kỳ để duy trì sức khỏe cho cây.''',
      ),
      Product(
        id: "5",
        name: "Cây Thủy Tiên",
        category: "Cây Cảnh",
        price: 180000,
        imageUrl: "assets/thuy_tien.jpg",
        description: '''Loài hoa của sự thanh tao và tinh khiết, thường được ưa chuộng trong các dịp lễ Tết.

✨ Đặc điểm: Hoa có hương thơm dịu nhẹ, lá xanh mướt, có thể trồng thủy sinh trong bình kính để lộ bộ rễ trắng muốt.
🌿 Ý nghĩa: Mang lại may mắn, khởi đầu mới tốt đẹp và sự thịnh vượng.
💧 Chăm sóc: Thay nước sạch thường xuyên và tránh đặt ở nơi có nhiệt độ quá cao.''',
      ),
      Product(
        id: "6",
        name: "Sen Đá Mix",
        category: "Cây Cảnh",
        price: 85000,
        imageUrl: "assets/sen1.jpg",
        description: '''Sự lựa chọn hoàn hảo cho bàn làm việc, mang lại cảm giác bình yên và thư giãn.

✨ Đặc điểm: Thân mọng nước, xếp thành hình bông hoa hồng xinh xắn. Đa dạng về màu sắc và chủng loại.
🌿 Ý nghĩa: Tượng trưng cho tình bạn bền chặt và sự kiên trì, không bỏ cuộc.
💧 Chăm sóc: Cần giá thể thoát nước tốt, tưới nước rất ít (chỉ khi đất khô hẳn) và cần nhiều ánh sáng.''',
      ),
      Product(
        id: "7",
        name: "Lan Hồ Điệp",
        category: "Cây Cảnh",
        price: 250000,
        imageUrl: "assets/lan_ho_diep.jpg",
        description: '''"Nữ hoàng của các loài hoa lan" với vẻ đẹp kiêu sa, lộng lẫy và cực kỳ bền màu.

✨ Đặc điểm: Cánh hoa to, tròn trịa, màu sắc rực rỡ từ trắng, tím đến vàng.
🌿 Ý nghĩa: Tượng trưng cho tình yêu hoàn hảo, sự giàu sang và quý phái.
💧 Chăm sóc: Tránh tưới nước trực tiếp lên hoa, giữ ẩm cho rễ nhưng không để ngập úng.''',
      ),
      Product(
        id: "8",
        name: "Cây Bonsai Nghệ Thuật",
        category: "Cây Cảnh",
        price: 1200000,
        imageUrl: "assets/bonsai.jpg",
        description: '''Mỗi cây Bonsai là một tác phẩm nghệ thuật sống, thể hiện triết lý hòa hợp giữa con người và thiên nhiên.

✨ Đặc điểm: Thân cây già nua, uốn lượn cổ kính kết hợp với tán lá được cắt tỉa tỉ mỉ.
🌿 Ý nghĩa: Thể hiện sự kiên nhẫn, tĩnh tâm và trường thọ.
💧 Chăm sóc: Đòi hỏi sự tỉ mỉ trong việc cắt tỉa và cung cấp đủ dinh dưỡng để cây giữ dáng đẹp.''',
      ),
      Product(
        id: "10",
        name: "Kiểng Lá Monstera",
        category: "Cây Cảnh",
        price: 350000,
        imageUrl: "assets/kieng_la.jpg",
        description: '''Dòng cây dẫn đầu xu hướng trang trí nội thất hiện đại (Urban Jungle).

✨ Đặc điểm: Lá có những vết xẻ và lỗ tự nhiên cực kỳ độc đáo và mang tính nghệ thuật cao.
🌿 Ý nghĩa: Tượng trưng cho sự phát triển mạnh mẽ và sự thăng tiến trong sự nghiệp.
💧 Chăm sóc: Ưa ẩm, thích bóng râm, rất phù hợp để góc phòng hoặc cạnh kệ sách.''',
      ),
      Product(
        id: "11",
        name: "Hoa Hồng Leo",
        category: "Cây Cảnh",
        price: 180000,
        imageUrl: "assets/hoa_hong.jpg",
        description: '''Mang lại vẻ đẹp lãng mạn và hương thơm nồng nàn cho ban công nhà bạn.

✨ Đặc điểm: Khả năng leo giàn tốt, hoa nở thành chùm với nhiều cánh xếp lớp cầu kỳ.
🌿 Ý nghĩa: Biểu tượng vĩnh cửu của tình yêu và sự hạnh phúc.
💧 Chăm sóc: Cần nắng nhiều (ít nhất 6 tiếng/ngày) và bón phân hoa hồng chuyên dụng.''',
      ),

      // ================= DANH MỤC: VẬT TƯ =================
      Product(
        id: "15",
        name: "Chậu Gốm Sứ Trắng",
        category: "Vật Tư",
        price: 120000,
        imageUrl: "assets/chau_su.jpg",
        description: '''Chậu sứ cao cấp tráng men bóng, thiết kế tối giản giúp tôn vinh hoàn hảo màu xanh của cây cảnh.

✨ Thiết kế: Đáy chậu có lỗ thoát nước thông minh tránh ngập úng rễ - nguyên nhân chính gây chết cây.
🌿 Chất liệu: Gốm nung nhiệt độ cao, chịu được nắng mưa, không bị ố vàng theo thời gian.''',
      ),
      Product(
        id: "16",
        name: "Bình Tưới Inox Gold",
        category: "Vật Tư",
        price: 250000,
        imageUrl: "assets/binh_tuoi.jpg",
        description: '''Bình tưới Inox 304 không gỉ với thiết kế vòi dài siêu mảnh chuyên dụng cho cây trong nhà.

✨ Ưu điểm: Vòi dài giúp tưới chính xác vào gốc, không làm ướt lá gây nấm bệnh cho các dòng như Sen đá, Lan.
🌿 Thẩm mỹ: Màu vàng sang trọng, có thể dùng làm vật trang trí trên kệ cây.''',
      ),
      Product(
        id: "17",
        name: "Giá Thể Hỗn Hợp",
        category: "Vật Tư",
        price: 45000,
        imageUrl: "assets/gt.jpg",
        description: '''Hỗn hợp đất trồng chuyên dụng được mix sẵn, giàu dinh dưỡng và cực kỳ tơi xốp.

✨ Thành phần: Gồm mụn dừa, vỏ trấu nung, đá Perlite và phân hữu cơ vi sinh.
🌿 Công dụng: Đảm bảo rễ cây luôn thông thoáng, không bị nén chặt đất sau một thời gian dài sử dụng.''',
      ),
      Product(
        id: "18",
        name: "Rêu Rừng Tự Nhiên",
        category: "Vật Tư",
        price: 35000,
        imageUrl: "assets/rêu.jpg",
        description: '''Rêu rừng đã qua xử lý sạch mầm bệnh, dùng để phủ mặt chậu hoặc làm tiểu cảnh Terrarium.

✨ Công dụng: Giữ ẩm tuyệt vời cho bề mặt đất, ngăn đất bắn ra ngoài khi tưới và tạo vẻ xanh mướt tự nhiên.
🌿 Ứng dụng: Rất tốt khi dùng cho các loại cây ưa ẩm như Lan, Dương xỉ.''',
      ),
      Product(
        id: "19",
        name: "Dớn Trắng Trồng Lan",
        category: "Vật Tư",
        price: 50000,
        imageUrl: "assets/don.jpg",
        description: '''Dớn sợi (phần rễ dương xỉ rừng) - loại giá thể không thể thiếu cho các tín đồ trồng Lan.

✨ Đặc điểm: Cấu trúc dạng sợi cực kỳ bền, không bị mục nát, giữ nước tốt nhưng vẫn đảm bảo thoáng khí tối đa.
🌿 Lợi ích: Giúp rễ Lan bám chắc và phát triển mạnh mẽ, hạn chế nấm mốc.''',
      ),
      Product(
        id: "20",
        name: "Kẹp Kie Chuyên Dụng",
        category: "Vật Tư",
        price: 15000,
        imageUrl: "assets/kepkie.jpg",
        description: '''Dụng cụ nhỏ nhưng cực kỳ hữu ích trong việc nhân giống và cố định mầm Lan (Kie).

✨ Thiết kế: Kẹp nhựa bền bỉ, độ co giãn vừa phải, không gây tổn thương hay làm trầy xước thân cây.
🌿 Công dụng: Giữ mầm non đứng vững, hướng sáng tốt để nhanh ra rễ.''',
      ),
      Product(
        id: "21",
        name: "Rêu Chile Nhập Khẩu",
        category: "Vật Tư",
        price: 150000,
        imageUrl: "assets/reu_chile.jpg",
        description: '''Dòng rêu cao cấp nhất thế giới chuyên dùng cho Lan hồ điệp và cây nắp ấm.

✨ Chất lượng: Khả năng ngậm nước gấp 20 lần trọng lượng cơ thể, giúp duy trì độ ẩm ổn định trong thời gian dài.
🌿 Ưu điểm: Sạch khuẩn, độ bền cao, giúp rễ cây luôn mát mẻ và phát triển khỏe mạnh.''',
      ),
      Product(
        id: "23",
        name: "Phân Trùn Quế Hữu Cơ",
        category: "Vật Tư",
        price: 65000,
        imageUrl: "assets/trùn.jpg",
        description: '''Nguồn dinh dưỡng "vàng" cho mọi loại cây trồng, hoàn toàn hữu cơ và an toàn cho môi trường.

✨ Lợi ích: Chứa đầy đủ các khoáng chất và vi sinh vật có lợi, giúp cây lớn nhanh, lá xanh dày và bóng mượt.
🌿 Đặc biệt: Không gây nóng rễ, không có mùi hôi, phù hợp cho cả cây trồng trong nhà.''',
      ),
      Product(
        id: "24",
        name: "Túi Đựng Đồ Nghề",
        category: "Vật Tư",
        price: 120000,
        imageUrl: "assets/tui_dung.jpg",
        description: '''Túi vải Canvas dày dặn chuyên dụng để đựng dụng cụ làm vườn mini.

✨ Thiết kế: Nhiều ngăn nhỏ xung quanh giúp sắp xếp kéo, xẻng, bình xịt một cách gọn gàng và dễ lấy.
🌿 Tiện lợi: Có quai xách chắc chắn, giúp bạn dễ dàng mang bộ đồ nghề ra ban công hoặc sân vườn.''',
      ),
      Product(
        id: "25",
        name: "Chậu Gỗ Nan Lan",
        category: "Vật Tư",
        price: 180000,
        imageUrl: "assets/chau_go.jpg",
        description: '''Chậu gỗ căm xe thiết kế dạng nan thưa, chuyên dụng cho các dòng Lan đa thân và đơn thân.

✨ Ưu điểm: Cực kỳ thông thoáng, giúp rễ Lan vươn ra ngoài đón gió và ánh sáng tự nhiên.
🌿 Độ bền: Chịu được độ ẩm cao, không mục nát khi tưới nước thường xuyên.''',
      ),
      Product(
        id: "26",
        name: "Than Củi Trồng Cây",
        category: "Vật Tư",
        price: 30000,
        imageUrl: "assets/than.jpg",
        description: '''Giá thể truyền thống nhưng cực kỳ hiệu quả trong việc xử lý nấm và giữ phân bón.

✨ Công dụng: Than củi có tính sát khuẩn cao, giúp bộ rễ tránh được các loại vi khuẩn gây thối.
🌿 Ứng dụng: Lót đáy chậu để tăng độ thoát nước hoặc trộn chung với giá thể trồng Lan.''',
      ),
      Product(
        id: "27",
        name: "Vỏ Thông Đã Xử Lý",
        category: "Vật Tư",
        price: 45000,
        imageUrl: "assets/ngô.jpg",
        description: '''Vỏ thông Habitat đã được sấy ở nhiệt độ cao để loại bỏ hoàn toàn nhựa và mầm bệnh.

✨ Đặc điểm: Có chứa chất resin tự nhiên giúp kháng khuẩn và xua đuổi côn trùng hại rễ.
🌿 Ưu điểm: Lâu mục, thoát nước cực tốt, là lựa chọn số 1 để trồng các dòng Lan quý.''',
      ),
      Product(
        id: "28",
        name: "Đá Masato Vàng",
        category: "Vật Tư",
        price: 55000,
        imageUrl: "assets/massato.jpg",
        description: '''Loại đá khoáng "thần thánh" dành cho các tín đồ yêu thích Sen đá và Xương rồng.

✨ Công dụng: Cung cấp khoáng chất, ổn định độ pH và giúp màu sắc của sen đá lên màu đẹp hơn (stress màu).
🌿 Thẩm mỹ: Màu vàng nhạt sang trọng, cực đẹp khi dùng để rải mặt chậu cây.''',
      ),
      Product(
        id: "29",
        name: "Đá Trân Châu (Perlite)",
        category: "Vật Tư",
        price: 35000,
        imageUrl: "assets/tran_chau.jpg",
        description: '''Những hạt đá trắng xốp nhẹ như bọt biển, là thành phần không thể thiếu trong đất trộn.

✨ Công dụng: Tạo các khoảng không gian khí trong đất, giúp bộ rễ không bị ngạt và thoát nước cực nhanh.
🌿 Đặc tính: Không ngậm nước quá mức, ngăn ngừa hiệu quả tình trạng thối rễ.''',
      ),
      Product(
        id: "30",
        name: "Vitamin B1 Kích Rễ",
        category: "Vật Tư",
        price: 45000,
        imageUrl: "assets/b1.jpg",
        description: '''Dung dịch dinh dưỡng chứa Vitamin B1 giúp cây nhanh chóng phục hồi sau khi thay chậu hoặc vận chuyển xa.

✨ Công dụng: Kích thích rễ non phát triển mạnh, giúp cây ăn phân bón tốt hơn và giảm stress cho cây.
🌿 Cách dùng: Pha loãng với nước xịt đều lên lá và gốc định kỳ 1 tuần/lần.''',
      ),
      Product(
        id: "31",
        name: "Thuốc Xịt Trừ Sâu Sinh Học",
        category: "Vật Tư",
        price: 95000,
        imageUrl: "assets/thuoc_xit.jpg",
        description: '''Giải pháp bảo vệ cây trồng an toàn, không độc hại cho người và vật nuôi trong nhà.

✨ Hiệu quả: Diệt trừ nhanh chóng rệp sáp, nhện đỏ và các loại sâu ăn lá thường gặp trên cây cảnh.
🌿 Ưu điểm: Chiết xuất từ thảo mộc, mùi thơm dễ chịu, có thể xịt trực tiếp trong phòng.''',
      ),
      Product(
        id: "32",
        name: "Đá Ngũ Sắc Phong Thủy",
        category: "Vật Tư",
        price: 40000,
        imageUrl: "assets/ngu_sac.jpg",
        description: '''Sự kết hợp của 5 loại đá màu sắc tượng trưng cho ngũ hành: Kim - Mộc - Thủy - Hỏa - Thổ.

✨ Công dụng: Dùng để rải mặt chậu cây thủy sinh hoặc chậu cây để bàn nhằm tăng cường vượng khí và may mắn.
🌿 Thẩm mỹ: Làm cho không gian chậu cây trở nên rực rỡ và bắt mắt hơn rất nhiều.''',
      ),
    ];
  }
}  
/*
import '../models/product.dart';

class MockData {
  static List<Product> getMockProducts() {
    return [
      // ================= DANH MỤC: CÂY CẢNH (10 MỤC) =================
      Product(
        id: "1",
        name: "Cây Hạnh Phúc",
        category: "Cây Cảnh",
        price: 450000,
        imageUrl: "https://images.pexels.com/photos/1084188/pexels-photo-1084188.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Cây mang ý nghĩa sung túc, mang lại không gian xanh mát và bình yên.",
      ),
      Product(
        id: "2",
        name: "Cây Lưỡi Hổ",
        category: "Cây Cảnh",
        price: 180000,
        imageUrl: "https://images.pexels.com/photos/1974508/pexels-photo-1974508.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Loại cây lọc không khí hàng đầu, rất dễ chăm sóc cho người mới.",
      ),
      Product(
        id: "3",
        name: "Cây Kim Tiền",
        category: "Cây Cảnh",
        price: 250000,
        imageUrl: "https://images.pexels.com/photos/7663986/pexels-photo-7663986.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Biểu tượng của tài lộc và sự thịnh vượng trong kinh doanh.",
      ),
      Product(
        id: "4",
        name: "Cây Bàng Singapore",
        category: "Cây Cảnh",
        price: 320000,
        imageUrl: "https://images.pexels.com/photos/7013399/pexels-photo-7013399.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Dáng cây thẳng, lá to xanh mướt, phù hợp trang trí phòng khách.",
      ),
      Product(
        id: "5",
        name: "Cây Trầu Bà Thanh Xuân",
        category: "Cây Cảnh",
        price: 290000,
        imageUrl: "https://images.pexels.com/photos/3125195/pexels-photo-3125195.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Lá xẻ độc đáo, tạo cảm giác nhiệt đới và thư giãn.",
      ),
      Product(
        id: "6",
        name: "Sen Đá Mix Màu",
        category: "Cây Cảnh",
        price: 120000,
        imageUrl: "https://images.pexels.com/photos/1459411/pexels-photo-1459411.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Tiểu cảnh sen đá nhiều màu sắc, nhỏ gọn để bàn.",
      ),
      Product(
        id: "7",
        name: "Xương Rồng Tai Thỏ",
        category: "Cây Cảnh",
        price: 150000,
        imageUrl: "https://images.pexels.com/photos/1903965/pexels-photo-1903965.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Dễ thương, chịu hạn cực tốt, ít cần tưới nước.",
      ),
      Product(
        id: "8",
        name: "Cây Kim Ngân",
        category: "Cây Cảnh",
        price: 220000,
        imageUrl: "https://images.pexels.com/photos/1470168/pexels-photo-1470168.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Thân bím tết độc đáo, thu hút năng lượng tích cực.",
      ),
      Product(
        id: "9",
        name: "Cây Lan Ý (Huệ Hòa Bình)",
        category: "Cây Cảnh",
        price: 195000,
        imageUrl: "https://images.pexels.com/photos/3952029/pexels-photo-3952029.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Hoa trắng thanh thoát, lọc bỏ các khí độc trong nhà.",
      ),
      Product(
        id: "10",
        name: "Cây Ngũ Gia Bì",
        category: "Cây Cảnh",
        price: 260000,
        imageUrl: "https://images.pexels.com/photos/1030951/pexels-photo-1030951.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Giúp đuổi muỗi tự nhiên và làm xanh không gian sống.",
      ),

      Product(
        id: "11",
        name: "Cây Hạnh Phúc (Size Đại)",
        category: "Cây Cảnh",
        price: 450000,
        imageUrl: "https://images.pexels.com/photos/1084188/pexels-photo-1084188.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Cây Hạnh Phúc mang ý nghĩa sâu sắc về sự gắn kết và bình yên cho gia đình. Với tán lá xanh mướt, dày dạn, cây không chỉ là vật trang trí sang trọng mà còn là một bộ máy lọc không khí tự nhiên tuyệt vời, loại bỏ các chất độc hại trong phòng khách.",
      ),
      Product(
        id: "12",
        name: "Cây Lưỡi Hổ Thái",
        category: "Cây Cảnh",
        price: 180000,
        imageUrl: "https://images.pexels.com/photos/1974508/pexels-photo-1974508.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Lưỡi Hổ được mệnh danh là loài cây 'không thể chết'. Đặc điểm nổi bật nhất là khả năng giải phóng oxy vào ban đêm, giúp bạn có giấc ngủ sâu hơn. Phù hợp đặt trong phòng ngủ hoặc góc làm việc thiếu sáng.",
      ),
      Product(
        id: "13",
        name: "Monstera Deliciosa (Trầu Bà Lá Xẻ)",
        category: "Cây Cảnh",
        price: 550000,
        imageUrl: "https://images.pexels.com/photos/3125195/pexels-photo-3125195.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Được mệnh danh là 'Quái vật rừng xanh', Monstera mang vẻ đẹp hoang dã với những vết xẻ tự nhiên trên lá. Đây là biểu tượng của phong cách nội thất Scandinavian hiện đại, giúp không gian trở nên đẳng cấp và nghệ thuật.",
      ),
      Product(
        id: "14",
        name: "Cây Bàng Singapore",
        category: "Cây Cảnh",
        price: 320000,
        imageUrl: "https://images.pexels.com/photos/7013399/pexels-photo-7013399.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Với thân cây thẳng tắp và lá to tròn, Bàng Singapore tượng trưng cho sự chính trực và năng lượng tích cực. Cây rất dễ chăm sóc, ít rụng lá, phù hợp trang trí tại các sảnh lớn hoặc cạnh cửa sổ.",
      ),
      Product(
        id: "15",
        name: "Xương Rồng Trụ Mexico",
        category: "Cây Cảnh",
        price: 850000,
        imageUrl: "https://images.pexels.com/photos/1903965/pexels-photo-1903965.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Dòng xương rồng cảnh cao cấp mang phong cách Địa Trung Hải. Cây có hình dáng trụ đứng vững chãi, chịu hạn cực tốt và có tuổi thọ rất cao, là điểm nhấn độc đáo cho những không gian tối giản (Minimalism).",
      ),
      Product(
        id: "16",
        name: "Cây Lan Ý Mỹ",
        category: "Cây Cảnh",
        price: 195000,
        imageUrl: "https://images.pexels.com/photos/3952029/pexels-photo-3952029.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Lan Ý không chỉ sở hữu những đóa hoa trắng thanh thoát mà còn đứng đầu trong danh sách các loài cây lọc khí của NASA. Cây có thể hấp thụ sóng điện từ từ các thiết bị điện tử trong nhà.",
      ),
      Product(
        id: "17",
        name: "Bonsai Mai Chiếu Thủy",
        category: "Cây Cảnh",
        price: 1200000,
        imageUrl: "https://images.pexels.com/photos/1470168/pexels-photo-1470168.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Tác phẩm nghệ thuật sống với dáng thế uốn lượn tinh tế. Hoa Mai Chiếu Thủy nhỏ li ti, có mùi thơm dịu nhẹ nồng nàn, mang lại cảm giác thư thái tuyệt đối cho người thưởng ngoạn.",
      ),

      // ================= DANH MỤC: VẬT TƯ (10 MỤC) =================
      Product(
        id: "11",
        name: "Chậu Gốm Sứ Trắng",
        category: "Vật Tư",
        price: 135000,
        imageUrl: "https://images.pexels.com/photos/1030951/pexels-photo-1030951.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Chậu gốm tráng men, có lỗ thoát nước tốt.",
      ),
      Product(
        id: "12",
        name: "Bình Tưới Cầm Tay",
        category: "Vật Tư",
        price: 85000,
        imageUrl: "https://images.pexels.com/photos/3153522/pexels-photo-3153522.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Dung tích 1.5L, có đầu xịt phun sương tiện lợi.",
      ),
      Product(
        id: "13",
        name: "Bộ 3 Dụng Cụ Làm Vườn",
        category: "Vật Tư",
        price: 150000,
        imageUrl: "https://images.pexels.com/photos/4505171/pexels-photo-4505171.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Gồm xẻng, cào, cuốc mini bằng thép không gỉ.",
      ),
      Product(
        id: "14",
        name: "Đất Sạch Tribat",
        category: "Vật Tư",
        price: 45000,
        imageUrl: "https://images.pexels.com/photos/1301856/pexels-photo-1301856.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Đất hữu cơ giàu dinh dưỡng, tơi xốp.",
      ),
      Product(
        id: "15",
        name: "Phân Bón Lá NPK",
        category: "Vật Tư",
        price: 30000,
        imageUrl: "https://images.pexels.com/photos/4127633/pexels-photo-4127633.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Giúp cây phát triển bộ lá xanh dày và khỏe mạnh.",
      ),
      Product(
        id: "16",
        name: "Kéo Tỉa Cành Chuyên Dụng",
        category: "Vật Tư",
        price: 125000,
        imageUrl: "https://images.pexels.com/photos/3800481/pexels-photo-3800481.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Lưỡi thép SK5 siêu sắc, cắt tỉa nhẹ nhàng.",
      ),
      Product(
        id: "17",
        name: "Giá Thể Xơ Dừa",
        category: "Vật Tư",
        price: 25000,
        imageUrl: "https://images.pexels.com/photos/1105191/pexels-photo-1105191.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Giúp giữ ẩm và tạo độ thoáng cho rễ cây.",
      ),
      Product(
        id: "18",
        name: "Bình Xịt Áp Suất 2L",
        category: "Vật Tư",
        price: 110000,
        imageUrl: "https://images.pexels.com/photos/4505165/pexels-photo-4505165.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Bình xịt áp lực cao chuyên dùng phun thuốc hoặc tưới lan.",
      ),
      Product(
        id: "19",
        name: "Sỏi Trắng Trang Trí",
        category: "Vật Tư",
        price: 20000,
        imageUrl: "https://images.pexels.com/photos/1029604/pexels-photo-1029604.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Sỏi tự nhiên dùng rải mặt chậu cây thêm thẩm mỹ.",
      ),
      Product(
        id: "20",
        name: "Đèn LED Trồng Cây",
        category: "Vật Tư",
        price: 350000,
        imageUrl: "https://images.pexels.com/photos/2870404/pexels-photo-2870404.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Quang phổ đầy đủ giúp cây phát triển trong nhà thiếu sáng.",
      ),

      Product(
        id: "11",
        name: "Đá Pumice (Đá Núi Lửa)",
        category: "Vật Tư",
        price: 35000,
        imageUrl: "https://images.pexels.com/photos/1029604/pexels-photo-1029604.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Giải pháp hoàn hảo để trộn giá thể cho sen đá và xương rồng. Đá Pumice với cấu trúc nhiều lỗ li ti giúp thoát nước cực nhanh, ngăn chặn tình trạng thối rễ, đồng thời cung cấp oxy tối đa cho bộ rễ phát triển.",
      ),
      Product(
        id: "12",
        name: "Đá Masato Vàng Trang Trí",
        category: "Vật Tư",
        price: 55000,
        imageUrl: "https://images.pexels.com/photos/1301856/pexels-photo-1301856.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Dòng đá khoáng cao cấp thường được dùng để rải mặt chậu. Đá Masato không chỉ giúp chậu cây trông sang trọng hơn mà còn có khả năng ổn định độ pH của đất và giữ cho màu sắc của sen đá luôn rực rỡ.",
      ),
      Product(
        id: "13",
        name: "Đá Akadama Nhật Bản",
        category: "Vật Tư",
        price: 120000,
        imageUrl: "https://images.pexels.com/photos/1105191/pexels-photo-1105191.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Được mệnh danh là 'Vua của các loại đất trồng Bonsai'. Akadama là đất sét nung ở nhiệt độ cao, có độ bền cơ học tốt, không bị rã khi tưới nước, giúp duy trì độ thoáng khí lý tưởng cho những cây cảnh giá trị cao.",
      ),
      Product(
        id: "14",
        name: "Phân Trùn Quế Nguyên Chất",
        category: "Vật Tư",
        price: 45000,
        imageUrl: "https://images.pexels.com/photos/4505171/pexels-photo-4505171.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Nguồn dinh dưỡng hữu cơ an toàn và bền vững cho cây trồng. Phân trùn quế giúp cải tạo đất, kích thích bộ rễ phát triển mạnh mẽ và tăng khả năng kháng bệnh tự nhiên cho cây mà không gây nóng rễ.",
      ),
      Product(
        id: "15",
        name: "Bình Tưới Inox Gold Luxury",
        category: "Vật Tư",
        price: 280000,
        imageUrl: "https://images.pexels.com/photos/3153522/pexels-photo-3153522.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Sản phẩm không chỉ dùng để tưới cây mà còn là vật trang trí đẳng cấp. Chất liệu Inox 304 mạ vàng sang trọng với vòi dài siêu mảnh, giúp bạn tưới chính xác vào gốc sen đá mà không làm ướt lá.",
      ),
      Product(
        id: "16",
        name: "Bộ Dụng Cụ Làm Vườn 10 Món",
        category: "Vật Tư",
        price: 350000,
        imageUrl: "https://images.pexels.com/photos/6223835/pexels-photo-6223835.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Bộ combo đầy đủ từ kéo cắt tỉa, xẻng xúc đất đến cào rễ. Tất cả được đựng trong túi vải canvas bền bỉ, giúp bạn dễ dàng chăm sóc khu vườn nhỏ của mình một cách chuyên nghiệp nhất.",
      ),
      Product(
        id: "17",
        name: "Giá Thể Mix Sẵn (Premium)",
        category: "Vật Tư",
        price: 85000,
        imageUrl: "https://images.pexels.com/photos/4505165/pexels-photo-4505165.jpeg?auto=compress&cs=tinysrgb&w=800",
        description: "Công thức độc quyền gồm đá Perlite, Vermiculite, mụn dừa và vỏ thông. Phù hợp cho hầu hết các loại cây trồng trong nhà, đảm bảo độ tơi xốp suốt 6 tháng mà không bị nén chặt.",
      ),
    ];
  }
}
*/