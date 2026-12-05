import 'package:material_ui/material_ui.dart';

class TemperatureConverterScreen extends StatefulWidget {
  const TemperatureConverterScreen({super.key});

  @override
  State<TemperatureConverterScreen> createState() =>
      _TemperatureConverterScreenState();
}

class _TemperatureConverterScreenState
    extends State<TemperatureConverterScreen> {
  final _controller = TextEditingController();
  final _units = ['Celsius', 'Fahrenheit', 'Kelvin'];
  String _from = 'Celsius';
  String _to = 'Fahrenheit';
  String _result = '';

  double _toCelsius(double v, String u) {
    switch (u) {
      case 'Fahrenheit':
        return (v - 32) * 5 / 9;
      case 'Kelvin':
        return v - 273.15;
      default:
        return v;
    }
  }

  double _fromCelsius(double c, String u) {
    switch (u) {
      case 'Fahrenheit':
        return c * 9 / 5 + 32;
      case 'Kelvin':
        return c + 273.15;
      default:
        return c;
    }
  }

  void _convert() {
    final v = double.tryParse(_controller.text.replaceAll(',', '.'));
    setState(() {
      _result = v == null
          ? 'Vui lòng nhập số hợp lệ'
          : '${_fromCelsius(_toCelsius(v, _from), _to).toStringAsFixed(2)} $_to';
    });
  }

  Widget _dropdown(String value, ValueChanged<String?> onChanged) {
    return DropdownButton<String>(
      value: value,
      isExpanded: true,
      items: _units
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
            keyboardType: const TextInputType.numberWithOptions(
                decimal: true, signed: true),
            decoration: const InputDecoration(
                labelText: 'Nhập nhiệt độ', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 16),
          Row(children: [
            Expanded(child: _dropdown(_from, (v) => setState(() => _from = v!))),
            const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Icon(Icons.arrow_forward)),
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