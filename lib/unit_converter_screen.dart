import 'package:material_ui/material_ui.dart';

class UnitConverterScreen extends StatefulWidget {
  const UnitConverterScreen({super.key});

  @override
  State<UnitConverterScreen> createState() => _UnitConverterScreenState();
}

class _UnitConverterScreenState extends State<UnitConverterScreen> {
  // hệ số quy đổi về mét
  static const Map<String, double> _factors = {
    'mm': 0.001,
    'cm': 0.01,
    'm': 1,
    'km': 1000,
    'inch': 0.0254,
    'foot': 0.3048,
  };

  final _controller = TextEditingController();
  String _from = 'm';
  String _to = 'cm';
  String _result = '';

  void _convert() {
    final v = double.tryParse(_controller.text.replaceAll(',', '.'));
    setState(() {
      _result = v == null
          ? 'Vui lòng nhập số hợp lệ'
          : '${(v * _factors[_from]! / _factors[_to]!).toStringAsFixed(4)} $_to';
    });
  }

  Widget _dropdown(String value, ValueChanged<String?> onChanged) {
    return DropdownButton<String>(
      value: value,
      isExpanded: true,
      items: _factors.keys
          .map((u) => DropdownMenuItem(value: u, child: Text(u)))
          .toList(),
      onChanged: onChanged,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          TextField(
            controller: _controller,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
                labelText: 'Nhập độ dài', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 16),
          Row(children: [
            Expanded(child: _dropdown(_from, (v) => setState(() => _from = v!))),
            const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Icon(Icons.swap_horiz)),
            Expanded(child: _dropdown(_to, (v) => setState(() => _to = v!))),
          ]),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: _convert, child: const Text('Chuyển đổi')),
          const SizedBox(height: 24),
          Text(_result,
              style:
                  const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}