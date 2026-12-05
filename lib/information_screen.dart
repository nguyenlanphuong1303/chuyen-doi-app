// Giao diện thông tin cá nhân + đăng xuất (phiên bản thuần)
import 'package:material_ui/material_ui.dart';

class InformationScreen extends StatelessWidget {
  const InformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Không dùng Scaffold/AppBar riêng vì HomeScreen đã có sẵn
    return Container(
      color: Colors.blueGrey[50],
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                // Hình đại diện
                const CircleAvatar(
                  radius: 70.0,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 80, color: Colors.teal),
                ),
                const SizedBox(height: 15.0),

                // Họ tên
                const Text(
                  'Nguyễn Lan Phương',
                  style: TextStyle(
                    fontSize: 28.0,
                    color: Colors.black87,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5.0),

                // Khoa
                Text(
                  'Khoa: Công Nghệ Thông Tin',
                  style: TextStyle(
                    color: Colors.teal.shade700,
                    fontSize: 18.0,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(
                  height: 20.0,
                  width: 250.0,
                  child: Divider(
                    color: Colors.teal.shade200,
                    thickness: 1,
                  ),
                ),

                // Thẻ thông tin liên lạc
                InfoCard(
                  text: '030382613031',
                  icon: Icons.phone,
                  onPressed: () {
                    debugPrint('Chức năng gọi điện cần thư viện url_launcher.');
                  },
                ),
                InfoCard(
                  text: 'nguyenphuong2005b@gmail.com',
                  icon: Icons.email,
                  onPressed: () {
                    debugPrint('Chức năng gửi email cần thư viện url_launcher.');
                  },
                ),

                const SizedBox(height: 30.0),

                // Nút Đăng xuất
                ElevatedButton.icon(
                  onPressed: () {
                    // TODO: Thêm logic đăng xuất (ví dụ quay về màn hình đăng nhập)
                    debugPrint('Nút Đăng xuất đã được nhấn');
                  },
                  icon: const Icon(Icons.logout, color: Colors.white),
                  label: const Text(
                    'Đăng Xuất',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.0),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Widget tái sử dụng cho các thẻ thông tin (Điện thoại, Email)
class InfoCard extends StatelessWidget {
  final String text;
  final IconData icon;
  final VoidCallback onPressed;

  const InfoCard({
    super.key,
    required this.text,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 25.0),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        onTap: onPressed,
        leading: Icon(icon, color: Colors.teal),
        title: Text(
          text,
          style: TextStyle(
            color: Colors.teal.shade900,
            fontSize: 18.0,
          ),
        ),
      ),
    );
  }
}
