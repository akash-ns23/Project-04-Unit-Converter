import 'package:flutter/material.dart';

void main() {
  // Lightweight checks for the pure conversion functions.
  assert((convertLinear(1, 'km', 'm', lengthUnits) - 1000).abs() < 0.0001);
  assert((convertLinear(1, 'lb', 'kg', weightUnits) - 0.45359237).abs() < 0.0001);
  assert((convertTemperature(100, '°C', '°F') - 212).abs() < 0.0001);
  runApp(const UnitConverterApp());
}

const Color ink = Color(0xFF172B4D);
const Color blue = Color(0xFF356AE6);
const Color canvas = Color(0xFFF5F7FB);

class UnitDefinition {
  final String label;
  final String symbol;
  final double factor;
  const UnitDefinition(this.label, this.symbol, this.factor);
}

class ConverterCategory {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color accent;
  final List<UnitDefinition> units;
  final bool isTemperature;

  const ConverterCategory({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accent,
    required this.units,
    this.isTemperature = false,
  });
}

const lengthUnits = <String, double>{
  'm': 1.0,
  'km': 1000.0,
  'cm': 0.01,
  'mm': 0.001,
  'mile': 1609.344,
  'ft': 0.3048,
  'in': 0.0254,
};

const weightUnits = <String, double>{
  'kg': 1.0,
  'g': 0.001,
  'mg': 0.000001,
  'lb': 0.45359237,
  'oz': 0.028349523125,
  'tonne': 1000.0,
};

double convertLinear(
  double value,
  String from,
  String to,
  Map<String, double> units,
) {
  final baseValue = value * units[from]!;
  return baseValue / units[to]!;
}

double convertTemperature(double value, String from, String to) {
  double celsius;
  switch (from) {
    case '°F':
      celsius = (value - 32) * 5 / 9;
      break;
    case 'K':
      celsius = value - 273.15;
      break;
    default:
      celsius = value;
  }

  switch (to) {
    case '°F':
      return celsius * 9 / 5 + 32;
    case 'K':
      return celsius + 273.15;
    default:
      return celsius;
  }
}

const categories = <ConverterCategory>[
  ConverterCategory(
    title: 'Length',
    subtitle: 'Distance, height and dimensions',
    icon: Icons.straighten_rounded,
    accent: Color(0xFF356AE6),
    units: [
      UnitDefinition('Meter', 'm', 1),
      UnitDefinition('Kilometer', 'km', 1000),
      UnitDefinition('Centimeter', 'cm', 0.01),
      UnitDefinition('Millimeter', 'mm', 0.001),
      UnitDefinition('Mile', 'mile', 1609.344),
      UnitDefinition('Foot', 'ft', 0.3048),
      UnitDefinition('Inch', 'in', 0.0254),
    ],
  ),
  ConverterCategory(
    title: 'Weight',
    subtitle: 'Mass for everyday measurements',
    icon: Icons.scale_rounded,
    accent: Color(0xFF168A70),
    units: [
      UnitDefinition('Kilogram', 'kg', 1),
      UnitDefinition('Gram', 'g', 0.001),
      UnitDefinition('Milligram', 'mg', 0.000001),
      UnitDefinition('Pound', 'lb', 0.45359237),
      UnitDefinition('Ounce', 'oz', 0.028349523125),
      UnitDefinition('Metric tonne', 'tonne', 1000),
    ],
  ),
  ConverterCategory(
    title: 'Temperature',
    subtitle: 'Celsius, Fahrenheit and Kelvin',
    icon: Icons.thermostat_rounded,
    accent: Color(0xFFE27A42),
    isTemperature: true,
    units: [
      UnitDefinition('Celsius', '°C', 1),
      UnitDefinition('Fahrenheit', '°F', 1),
      UnitDefinition('Kelvin', 'K', 1),
    ],
  ),
];

class UnitConverterApp extends StatelessWidget {
  const UnitConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Unitly — Unit Converter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: canvas,
        colorScheme: ColorScheme.fromSeed(seedColor: blue),
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: canvas,
          foregroundColor: ink,
          elevation: 0,
          centerTitle: false,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFF7F9FC),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFFE4E9F2)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFFE4E9F2)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: blue, width: 1.5),
          ),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.swap_horiz_rounded, color: blue, size: 29),
            SizedBox(width: 9),
            Text('Unitly', style: TextStyle(fontWeight: FontWeight.w800)),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 18),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: const Color(0xFFE8EEFF),
              borderRadius: BorderRadius.circular(30),
            ),
            child: const Text(
              'CONVERTER',
              style: TextStyle(
                color: blue,
                fontSize: 10,
                fontWeight: FontWeight.w800,
                letterSpacing: 1,
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(22, 18, 22, 30),
              children: [
                Container(
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF172B4D), Color(0xFF315DAE)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'MEASURE WITH CONFIDENCE',
                        style: TextStyle(
                          color: Color(0xFFB9CCFF),
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.7,
                        ),
                      ),
                      SizedBox(height: 14),
                      Text(
                        'Every unit.\nOne simple place.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          height: 1.15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Fast, accurate conversions for the things you measure every day.',
                        style: TextStyle(
                          color: Color(0xFFDCE6FF),
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                const Text(
                  'Choose a converter',
                  style: TextStyle(
                    color: ink,
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 7),
                const Text(
                  'Select a category to get started.',
                  style: TextStyle(color: Color(0xFF758198), fontSize: 14),
                ),
                const SizedBox(height: 17),
                ...categories.map((category) => Padding(
                      padding: const EdgeInsets.only(bottom: 13),
                      child: CategoryCard(
                        category: category,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                            builder: (_) =>
                                ConverterPage(category: category),
                          ),
                        ),
                      ),
                    )),
                const SizedBox(height: 7),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.verified_rounded,
                        size: 16, color: Color(0xFF168A70)),
                    SizedBox(width: 7),
                    Text(
                      'Accurate formulas • Simple interface • Instant results',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 11,
                        color: Color(0xFF758198),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  final ConverterCategory category;
  final VoidCallback onTap;

  const CategoryCard({
    super.key,
    required this.category,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Container(
          padding: const EdgeInsets.all(17),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: const Color(0xFFE9EDF4)),
          ),
          child: Row(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: category.accent.withOpacity(0.11),
                  borderRadius: BorderRadius.circular(17),
                ),
                child: Icon(category.icon, color: category.accent, size: 27),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category.title,
                      style: const TextStyle(
                        color: ink,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      category.subtitle,
                      style: const TextStyle(
                        color: Color(0xFF758198),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_rounded,
                  color: Color(0xFF8793A8), size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class ConverterPage extends StatefulWidget {
  final ConverterCategory category;

  const ConverterPage({super.key, required this.category});

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  final TextEditingController _valueController =
      TextEditingController(text: '1');
  late String _from;
  late String _to;
  String? _error;

  @override
  void initState() {
    super.initState();
    _from = widget.category.units.first.symbol;
    _to = widget.category.units.length > 1
        ? widget.category.units[1].symbol
        : widget.category.units.first.symbol;
    _valueController.addListener(_recalculate);
  }

  @override
  void dispose() {
    _valueController.removeListener(_recalculate);
    _valueController.dispose();
    super.dispose();
  }

  void _recalculate() {
    final value = double.tryParse(_valueController.text.trim());
    setState(() {
      _error = _valueController.text.trim().isEmpty || value == null
          ? 'Enter a valid number to calculate the conversion.'
          : null;
    });
  }

  double? get _result {
    final value = double.tryParse(_valueController.text.trim());
    if (value == null) return null;
    if (widget.category.isTemperature) {
      return convertTemperature(value, _from, _to);
    }
    final units = {
      for (final unit in widget.category.units) unit.symbol: unit.factor,
    };
    return convertLinear(value, _from, _to, units);
  }

  String _format(double value) {
    if (!value.isFinite) return '—';
    final rounded = double.parse(value.toStringAsFixed(4));
    return rounded.toString();
  }

  void _swapUnits() {
    setState(() {
      final previous = _from;
      _from = _to;
      _to = previous;
    });
  }

  @override
  Widget build(BuildContext context) {
    final category = widget.category;
    final result = _result;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Go back',
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(category.title,
            style: const TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 650),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(22, 14, 22, 28),
              children: [
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: category.accent.withOpacity(0.10),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(17),
                        ),
                        child: Icon(category.icon,
                            color: category.accent, size: 28),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${category.title} converter',
                              style: const TextStyle(
                                color: ink,
                                fontSize: 19,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              category.subtitle,
                              style: const TextStyle(
                                color: Color(0xFF65728A),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Amount',
                  style: TextStyle(
                    color: ink,
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 9),
                TextField(
                  controller: _valueController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true, signed: true),
                  decoration: const InputDecoration(
                    hintText: 'Enter a value',
                    prefixIcon: Icon(Icons.edit_rounded),
                  ),
                ),
                if (_error != null) ...[
                  const SizedBox(height: 8),
                  Text(_error!,
                      style: const TextStyle(
                          color: Color(0xFFC13B48), fontSize: 12)),
                ],
                const SizedBox(height: 24),
                const Text(
                  'Convert units',
                  style: TextStyle(
                    color: ink,
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 10),
                _unitDropdown(
                  label: 'FROM',
                  value: _from,
                  onChanged: (value) {
                    if (value != null) setState(() => _from = value);
                  },
                ),
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: IconButton.filledTonal(
                      tooltip: 'Swap units',
                      onPressed: _swapUnits,
                      icon: const Icon(Icons.swap_vert_rounded),
                      style: IconButton.styleFrom(
                        foregroundColor: blue,
                        backgroundColor: const Color(0xFFE8EEFF),
                      ),
                    ),
                  ),
                ),
                _unitDropdown(
                  label: 'TO',
                  value: _to,
                  onChanged: (value) {
                    if (value != null) setState(() => _to = value);
                  },
                ),
                const SizedBox(height: 25),
                Container(
                  padding: const EdgeInsets.all(23),
                  decoration: BoxDecoration(
                    color: ink,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.auto_awesome_rounded,
                              color: Color(0xFFB9CCFF), size: 18),
                          SizedBox(width: 8),
                          Text(
                            'CONVERSION RESULT',
                            style: TextStyle(
                              color: Color(0xFFB9CCFF),
                              fontSize: 10,
                              letterSpacing: 1.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      Text(
                        result == null ? '—' : _format(result),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 35,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.8,
                        ),
                      ),
                      const SizedBox(height: 7),
                      Text(
                        '$_from  →  $_to',
                        style: const TextStyle(
                          color: Color(0xFFDCE6FF),
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 15),
                      const Divider(color: Color(0xFF40516E)),
                      const SizedBox(height: 8),
                      const Text(
                        'Result rounded to 4 decimal places.',
                        style: TextStyle(
                          color: Color(0xFFB6C2D7),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                OutlinedButton.icon(
                  onPressed: () {
                    setState(() {
                      _valueController.text = '1';
                      _from = category.units.first.symbol;
                      _to = category.units.length > 1
                          ? category.units[1].symbol
                          : category.units.first.symbol;
                      _error = null;
                    });
                  },
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Reset converter'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: ink,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    side: const BorderSide(color: Color(0xFFDCE2EC)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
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

  Widget _unitDropdown({
    required String label,
    required String value,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.fromLTRB(15, 11, 12, 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE4E9F2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF8793A8),
              fontSize: 10,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.3,
            ),
          ),
          DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              borderRadius: BorderRadius.circular(16),
              icon: const Icon(Icons.keyboard_arrow_down_rounded),
              items: widget.category.units
                  .map((unit) => DropdownMenuItem<String>(
                        value: unit.symbol,
                        child: Text(
                          '${unit.label} (${unit.symbol})',
                          style: const TextStyle(
                            color: ink,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ))
                  .toList(),
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}
