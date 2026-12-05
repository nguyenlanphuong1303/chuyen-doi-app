import 'package:material_ui/material_ui.dart';
import 'temperature_converter_screen.dart';
import 'unit_converter_screen.dart';
import 'information_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _widgetOptions = const <Widget>[
    TemperatureConverterScreen(), // giao diện chuyển đổi nhiệt độ
    UnitConverterScreen(), // giao diện chuyển đổi đơn vị
    InformationScreen(), // giao diện thông tin cá nhân
  ];

  void _onItemTapped(int index) {
    // hàm chuyển đổi giữa các tab
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ứng dụng chuyển đổi'),
      ),
      // IndexedStack giữ lại dữ liệu đã nhập khi đổi tab
      body: IndexedStack(index: _selectedIndex, children: _widgetOptions),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.thermostat),
            label: 'Nhiệt độ',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.swap_horiz),
            label: 'Đơn vị',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Cá nhân',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        onTap: _onItemTapped,
      ),
    );
  }
}
