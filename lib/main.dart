import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  // Đảm bảo không có thanh trạng thái/thanh điều hướng của hệ thống can thiệp vào mô phỏng
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'iPhone Thick Bezel Frame Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      // Bọc HomeScreen trong PhoneFrame để tạo khung điện thoại
      home: const PhoneFrame(
        child: HomeScreen(),
      ),
    );
  }
}

// ====================================================================
// WIDGET TẠO KHUNG ĐIỆN THOẠ iPHONE VỚI VIỀN DÀY VÀ NÚT VẬT LÝ
// ĐÃ ĐIỀU CHỈNH VỊ TRÍ NÚT BẤM ĐỂ CHÚNG CHỒNG LÊN VIỀN ĐEN
// ====================================================================

class PhoneFrame extends StatelessWidget {
  final Widget child;

  const PhoneFrame({
    super.key,
    required this.child,
  });

  // Tham số Khung và Màu Nền
  final Color _frameColor = Colors.black;
  final Color _backgroundColor = const Color(0xFFC7E6F3); // Màu nền xanh nhạt
  
  // KÍCH THƯỚC KHUNG
  final double _frameWidth = 300; 
  final double _frameHeight = 650; 
  
  // Tham số tạo viền
  final double _outerRadius = 40.0; 
  final double _innerRadius = 20.0; 
  final double _bezelThickness = 20.0; // Độ dày của viền đen (Bezel)

  // Tham số Nút Bấm Vật Lý
  // Đặt vị trí âm (-2.0) để nút (dày 4.0) lồi ra 1 nửa, chồng lên khung đen
  final double _buttonOffset = -2.0; 
  final double _buttonThickness = 4.0; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor, 
      body: Center(
        child: Container(
          width: _frameWidth, 
          height: _frameHeight, 
          decoration: BoxDecoration(
            color: _frameColor, 
            borderRadius: BorderRadius.circular(_outerRadius), 
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.5),
                spreadRadius: 2,
                blurRadius: 15,
                offset: const Offset(0, 8), 
              ),
            ],
          ),
          child: Stack(
            children: [
              // 1. Màn hình chính của ứng dụng (ĐÃ BỌC TRONG PADDING để tạo viền đen)
              Padding(
                padding: EdgeInsets.all(_bezelThickness), // Viền đen dày 20px
                child: ClipRRect(
                  // Bán kính nhỏ hơn để lộ ra viền đen (frameColor) dày hơn
                  borderRadius: BorderRadius.circular(_innerRadius),
                  child: child,
                ),
              ),

              // 2. Tai Thỏ (Notch)
              Positioned(
                top: _bezelThickness - 20.0,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    width: 120, 
                    height: 30, 
                    decoration: BoxDecoration(
                      color: _frameColor,
                      borderRadius: const BorderRadius.vertical(
                        bottom: Radius.circular(20.0), 
                      ),
                    ),
                  ),
                ),
              ),
              // 3. Thanh Loa (Earpiece)
              Positioned(
                top: _bezelThickness - 8.0,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey[800],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ),

              // ==================== NÚT BẤM VẬT LÝ (2 BÊN) ====================
              
              // Công Tắc Im Lặng (Mute Switch) - Bên trái
              Positioned(
                left: _buttonOffset, // -2.0 để chồng lên
                top: 100, 
                child: Container(
                  width: _buttonThickness,
                  height: 12,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),

              // Nút Tăng Âm Lượng - Bên trái
              Positioned(
                left: _buttonOffset, // -2.0 để chồng lên
                top: 140, 
                child: Container(
                  width: _buttonThickness,
                  height: 35,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),

              // Nút Giảm Âm Lượng - Bên trái
              Positioned(
                left: _buttonOffset, // -2.0 để chồng lên
                top: 195, 
                child: Container(
                  width: _buttonThickness,
                  height: 35,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),

              // Nút Nguồn/Khóa - Bên phải
              Positioned(
                right: _buttonOffset, // -2.0 để chồng lên
                top: 160, 
                child: Container(
                  width: _buttonThickness,
                  height: 60, 
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              
              // ========================================================
            ],
          ),
        ),
      ),
    );
  }
}

// ====================================================================
// WIDGET GIẢ LẬP HÌNH ẢNH (CUSTOM PAINTER)
// ====================================================================

// Giả lập hình ảnh Ngôi đền/Cổng Torii 
class TempleImage extends StatelessWidget {
  const TempleImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10.0),
        child: CustomPaint(
          size: const Size(80, 80),
          painter: TemplePainter(),
        ),
      ),
    );
  }
}

class TemplePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Path path = Path();
    final Paint darkPaint = Paint()..color = const Color(0xFF6A3D40);
    final Paint lightPaint = Paint()..color = const Color(0xFFE47B7F); 
    final Paint skyPaint = Paint()..color = const Color(0xFFE4B0B7); 

    // Bầu trời (Nền)
    canvas.drawRect(Offset.zero & size, skyPaint);

    // Núi/Phong cảnh
    path.moveTo(0, size.height * 0.7);
    path.lineTo(size.width, size.height * 0.6);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    canvas.drawPath(path, lightPaint);

    // Cổng Torii (Giả lập)
    canvas.drawRect(Rect.fromLTWH(size.width * 0.35, size.height * 0.4, size.width * 0.3, size.height * 0.05), darkPaint);
    canvas.drawRect(Rect.fromLTWH(size.width * 0.35, size.height * 0.55, size.width * 0.3, size.height * 0.03), darkPaint);
    canvas.drawRect(Rect.fromLTWH(size.width * 0.42, size.height * 0.4, size.width * 0.04, size.height * 0.35), darkPaint);
    canvas.drawRect(Rect.fromLTWH(size.width * 0.54, size.height * 0.4, size.width * 0.04, size.height * 0.35), darkPaint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

// ====================================================================
// WIDGET MÀN HÌNH ỨNG DỤNG (HOMESCREEN) - ĐÃ ĐIỀU CHỈNH FONT CHO KÍCH THƯỚC NHỎ HƠN
// ====================================================================

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Điều chỉnh padding và kích thước font cho phù hợp với khung 300x650
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: <Widget>[
          // SafeArea: chỉ áp dụng cho phần trên và hai bên, không áp dụng bottom
          SafeArea(
            bottom: false, 
            child: Padding(
              padding: const EdgeInsets.only(left: 15.0, right: 15.0, top: 4.0, bottom: 15.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  _buildStatusBar(),
                  const SizedBox(height: 20.0),
                  _buildWelcomeText(),
                  const SizedBox(height: 15.0),
                  _buildSearchBar(),
                  const SizedBox(height: 20.0),
                  _buildTitle('Saved Places'),
                  const SizedBox(height: 10.0),
                ],
              ),
            ),
          ),
          
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 15.0, right: 15.0),
              child: _buildSavedPlacesGrid(),
            ),
          ),

          // Home Indicator nằm ngoài SafeArea
          _buildHomeIndicator(),
          const SizedBox(height: 5.0), 
        ],
      ),
    );
  }

  // Thanh trạng thái (Status Bar)
  Widget _buildStatusBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        const Text(
          '12:15', 
          style: TextStyle(
            fontSize: 12, 
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ),
        Row(
          children: const <Widget>[
            Icon(Icons.notifications_none, size: 16, color: Colors.black),
            SizedBox(width: 8),
            Icon(Icons.star, size: 16, color: Colors.black), 
          ],
        ),
      ],
    );
  }

  // Lời chào
  Widget _buildWelcomeText() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Welcome,', 
          style: TextStyle(
            fontSize: 30, 
            fontWeight: FontWeight.w400,
            color: Colors.black,
            height: 1.1,
          ),
        ),
        Text(
          'Charlie', 
          style: TextStyle(
            fontSize: 30, 
            fontWeight: FontWeight.w700,
            color: Colors.black,
            height: 1.1,
          ),
        ),
      ],
    );
  }

  // Thanh Tìm Kiếm
  Widget _buildSearchBar() {
    return Container(
      height: 40, 
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(color: const Color(0xFFC5DAF7), width: 1.5), 
      ),
      child: TextField(
        textAlignVertical: TextAlignVertical.center,
        decoration: InputDecoration(
          hintText: 'Search', 
          hintStyle: TextStyle(color: Colors.grey.shade600, fontSize: 13),
          prefixIcon: Icon(Icons.search, color: Colors.grey.shade600, size: 16),
          border: InputBorder.none, 
          contentPadding: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
        ),
      ),
    );
  }

  // Tiêu đề
  Widget _buildTitle(String title) {
    return Text(
      title, 
      style: const TextStyle(
        fontSize: 15, 
        fontWeight: FontWeight.w600,
        color: Colors.black87,
      ),
    );
  }

  // Lưới Địa Điểm
  Widget _buildSavedPlacesGrid() {
    return GridView.count(
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 10.0,
      mainAxisSpacing: 10.0,
      childAspectRatio: 1.0, 
      children: <Widget>[
        // 1. Temple/Torii Gate (Pink/Purple)
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFE4B0B7),
            borderRadius: BorderRadius.circular(15.0),
          ),
          child: const TempleImage(), 
        ),
        // 2. Cathedral (Blue/Sky)
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFA5D8F2),
            borderRadius: BorderRadius.circular(15.0),
          ),
          child: Center(
            child: Icon(Icons.church, size: 40, color: Colors.blue.shade600),
          ),
        ),
        // 3. Castle (Dark Blue/Green)
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFF67B2D0),
            borderRadius: BorderRadius.circular(15.0),
          ),
          child: Center(
            child: Icon(Icons.castle, size: 40, color: Colors.blue.shade900),
          ),
        ),
        // 4. Colosseum (Yellow/Brown)
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF7E4B3),
            borderRadius: BorderRadius.circular(15.0),
          ),
          child: Center(
            child: Icon(Icons.location_city, size: 40, color: Colors.brown.shade400),
          ),
        ),
      ],
    );
  }

  // Thanh Home Indicator
  Widget _buildHomeIndicator() {
    return Center(
      child: Container(
        width: 100, 
        height: 4, 
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(10.0),
        ),
      ),
    );
  }
}