import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_theme.dart';
import '../services/salary_service.dart';

class SalaryScreen extends ConsumerStatefulWidget {
  const SalaryScreen({super.key});

  @override
  ConsumerState<SalaryScreen> createState() => _SalaryScreenState();
}

class _SalaryScreenState extends ConsumerState<SalaryScreen> {
  String _fromCity = 'Washington DC';
  String _toCity = 'Addis Ababa';
  double _salary = 85000;
  final TextEditingController _salaryController = TextEditingController(text: '85000');
  
  NumberFormat get _sourceCurrencyFormat {
    final currency = _cities[_fromCity]?.currency ?? 'USD';
    final symbol = _getCurrencySymbol(currency);
    return NumberFormat.currency(symbol: '$symbol ', decimalDigits: 0);
  }

  NumberFormat get _targetCurrencyFormat {
    final currency = _cities[_toCity]?.currency ?? 'ETB';
    final symbol = _getCurrencySymbol(currency);
    return NumberFormat.currency(symbol: '$symbol ', decimalDigits: 0);
  }

  NumberFormat get _usdFormat => NumberFormat.currency(symbol: '\$', decimalDigits: 0);

  String _getCurrencySymbol(String code) {
    switch (code) {
      case 'USD': return '\$';
      case 'GBP': return '£';
      case 'EUR': return '€';
      case 'ETB': return 'Br';
      case 'AED': return 'AED';
      case 'CAD': return 'C\$';
      default: return code;
    }
  }
  
  // Use the service for calculations
  double get _equivalentSalary {
    final service = ref.read(salaryServiceProvider);
    return service.calculateEquivalentSalary(
      sourceAmount: _salary,
      sourceCity: _fromCity,
      targetCity: _toCity,
      sourceCurrency: _cities[_fromCity]?.currency ?? 'USD',
      targetCurrency: _cities[_toCity]?.currency ?? 'ETB',
    );
  }

  double get _purchasingPowerMultiplier {
    final service = ref.read(salaryServiceProvider);
    return service.calculatePurchasingPowerMultiplier(
      sourceCity: _fromCity,
      targetCity: _toCity,
    );
  }

  // Derived metrics
  double get _purchasingPowerIncrease => (_purchasingPowerMultiplier - 1) * 100;

  // Cost metrics
  double get _fromMonthlyCost => _cities[_fromCity]?.totalMonthlyCost ?? 0;
  double get _toMonthlyCost => _cities[_toCity]?.totalMonthlyCost ?? 0;
  double get _monthlySavingsIncrease {
    // Basic assumption: User keeps their salary and moves to cheaper city.
    // Savings increase is the difference in living costs.
    return _fromMonthlyCost - _toMonthlyCost;
  }

  final Map<String, _CityData> _cities = {
    'Washington DC': _CityData(
      name: 'Washington DC',
      country: 'USA',
      flag: '🇺🇸',
      currency: 'USD',
      rentAverage: 2400, // Updated 2024 avg
      groceriesAverage: 600,
      transportAverage: 250,
      utilitiesAverage: 180,
      diningAverage: 500,
      healthcareAverage: 300,
      entertainmentAverage: 300,
    ),
    'New York': _CityData(
      name: 'New York',
      country: 'USA',
      flag: '🇺🇸',
      currency: 'USD',
      rentAverage: 3800,
      groceriesAverage: 700,
      transportAverage: 130, // Subway
      utilitiesAverage: 200,
      diningAverage: 800,
      healthcareAverage: 350,
      entertainmentAverage: 500,
    ),
    'London': _CityData(
      name: 'London',
      country: 'UK',
      flag: '🇬🇧',
      currency: 'GBP',
      rentAverage: 2500,
      groceriesAverage: 400,
      transportAverage: 180,
      utilitiesAverage: 200,
      diningAverage: 350,
      healthcareAverage: 0, // NHS
      entertainmentAverage: 180,
    ),
    'Dubai': _CityData(
      name: 'Dubai',
      country: 'UAE',
      flag: '🇦🇪',
      currency: 'AED',
      rentAverage: 2000,
      groceriesAverage: 500,
      transportAverage: 200,
      utilitiesAverage: 250,
      diningAverage: 450,
      healthcareAverage: 150,
      entertainmentAverage: 250,
    ),
    'Toronto': _CityData(
      name: 'Toronto',
      country: 'Canada',
      flag: '🇨🇦',
      currency: 'CAD',
      rentAverage: 2100,
      groceriesAverage: 400,
      transportAverage: 130,
      utilitiesAverage: 140,
      diningAverage: 350,
      healthcareAverage: 0, // OHIP
      entertainmentAverage: 150,
    ),
    'Addis Ababa': _CityData(
      name: 'Addis Ababa',
      country: 'Ethiopia',
      flag: '🇪🇹',
      currency: 'ETB',
      rentAverage: 600,    // ~$600 for high-end apartment
      groceriesAverage: 250,
      transportAverage: 50,
      utilitiesAverage: 30,
      diningAverage: 150,
      healthcareAverage: 100, // Private clinic
      entertainmentAverage: 100,
    ),
  };

  _CityData get _fromCityData => _cities[_fromCity] ?? _cities.values.first;
  _CityData get _toCityData => _cities[_toCity]!;

  @override
  void dispose() {
    _salaryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Salary Converter'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: _showInfoDialog,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header description
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.accentBlue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.lightbulb, color: AppTheme.accentBlue),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'See what your salary is really worth in Ethiopia. '
                      'Compare purchasing power, not just exchange rates.',
                      style: TextStyle(color: Colors.grey[700], fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            // City selection
            Row(
              children: [
                Expanded(
                  child: _CitySelector(
                    label: 'From',
                    selectedCity: _fromCity,
                    cities: _cities.keys.toList(),
                    cityData: _cities,
                    onChanged: (city) {
                      setState(() {
                        _fromCity = city;
                        // Determine sensible default target if collision
                        if (_toCity == city) {
                          _toCity = city == 'Addis Ababa' ? 'Washington DC' : 'Addis Ababa';
                        }
                      });
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryGreen,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.arrow_forward, color: Colors.white, size: 20),
                  ),
                ),
                Expanded(
                  child: _CitySelector(
                    label: 'To',
                    selectedCity: _toCity,
                    cities: _cities.keys.where((c) => c != _fromCity).toList(),
                    cityData: _cities,
                    onChanged: (city) => setState(() => _toCity = city),
                    enabled: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            
            // Salary input
            Text('Your Annual Salary (${_cities[_fromCity]?.currency})', style: AppTextStyles.heading3),
            const SizedBox(height: 12),
            TextField(
              controller: _salaryController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                prefixText: '${_getCurrencySymbol(_cities[_fromCity]?.currency ?? "USD")} ',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.calculate),
                  onPressed: () {
                    final value = double.tryParse(_salaryController.text.replaceAll(',', ''));
                    if (value != null) {
                      setState(() => _salary = value);
                    }
                  },
                ),
              ),
              onChanged: (value) {
                final parsed = double.tryParse(value.replaceAll(',', ''));
                if (parsed != null) {
                  setState(() => _salary = parsed);
                }
              },
            ),
            const SizedBox(height: 8),
            
            // Quick salary buttons (Approximate values relevant to context)
            Wrap(
              spacing: 8,
              children: (_fromCity == 'Addis Ababa' 
                  ? [600000, 1200000, 2400000, 6000000] // ETB ranges
                  : [50000, 75000, 100000, 150000]      // USD/GBP ranges
                ).map((salary) {
                return ActionChip(
                  label: Text(_sourceCurrencyFormat.format(salary)),
                  onPressed: () {
                    setState(() {
                      _salary = salary.toDouble();
                      _salaryController.text = salary.toString();
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 32),
            
            // Results card
            Card(
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    colors: [
                      AppTheme.primaryGreen,
                      AppTheme.primaryGreen.withOpacity(0.8),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primaryGreen.withOpacity(0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Equivalent Lifestyle',
                          style: TextStyle(color: Colors.white.withOpacity(0.9)),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${_purchasingPowerIncrease > 0 ? '+' : ''}${_purchasingPowerIncrease.toStringAsFixed(0)}% purchasing power',
                            style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      _targetCurrencyFormat.format(_equivalentSalary),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        letterSpacing: -1,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'in ${_toCity} affords the same lifestyle as ${_sourceCurrencyFormat.format(_salary)} in ${_fromCity}',
                      style: TextStyle(color: Colors.white.withOpacity(0.95), fontSize: 15, height: 1.4),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.trending_up, color: AppTheme.primaryYellow, size: 20),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              'Your money goes ${_purchasingPowerMultiplier.toStringAsFixed(1)}x further in Addis!',
                              style: const TextStyle(
                                color: AppTheme.primaryYellow,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // Monthly cost breakdown
            Text('Monthly Cost Comparison', style: AppTextStyles.heading3),
            const SizedBox(height: 16),
            
            _CostComparisonRow(
              category: '🏠 Rent (1BR)',
              fromCost: _fromCityData.rentAverage,
              toCost: _toCityData.rentAverage,
              fromCity: _fromCity,
              toCity: _toCity,
            ),
            _CostComparisonRow(
              category: '🛒 Groceries',
              fromCost: _fromCityData.groceriesAverage,
              toCost: _toCityData.groceriesAverage,
              fromCity: _fromCity,
              toCity: _toCity,
            ),
            _CostComparisonRow(
              category: '🚗 Transport',
              fromCost: _fromCityData.transportAverage,
              toCost: _toCityData.transportAverage,
              fromCity: _fromCity,
              toCity: _toCity,
            ),
            _CostComparisonRow(
              category: '💡 Utilities',
              fromCost: _fromCityData.utilitiesAverage,
              toCost: _toCityData.utilitiesAverage,
              fromCity: _fromCity,
              toCity: _toCity,
            ),
            _CostComparisonRow(
              category: '🍽️ Dining Out',
              fromCost: _fromCityData.diningAverage,
              toCost: _toCityData.diningAverage,
              fromCity: _fromCity,
              toCity: _toCity,
            ),
            _CostComparisonRow(
              category: '🏥 Healthcare',
              fromCost: _fromCityData.healthcareAverage,
              toCost: _toCityData.healthcareAverage,
              fromCity: _fromCity,
              toCity: _toCity,
            ),
            
            const Divider(height: 32),
            
            // Total comparison
            Card(
              color: AppTheme.primaryYellow.withOpacity(0.1),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total Monthly Cost',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          'Save ${_usdFormat.format(_monthlySavingsIncrease)}/month (Est. USD)',
                          style: const TextStyle(
                            color: AppTheme.primaryGreen,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(_fromCity, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                              Text(
                                _usdFormat.format(_fromMonthlyCost),
                                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.arrow_forward, color: Colors.grey),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(_toCity, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                              Text(
                                _usdFormat.format(_toMonthlyCost),
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.primaryGreen,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // Important notes
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.orange.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.warning_amber, color: Colors.orange),
                      const SizedBox(width: 8),
                      Text(
                        'Reality Check',
                        style: AppTextStyles.heading3.copyWith(color: Colors.orange[800]),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '• International schools can cost \$15,000-\$25,000/year\n'
                    '• Imported goods cost 2-3x more than local alternatives\n'
                    '• Quality healthcare may require out-of-pocket payments\n'
                    '• Power outages may require generator backup\n'
                    '• Rent in expat-friendly areas (Bole) is higher',
                    style: TextStyle(color: Colors.grey[700], height: 1.6),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Data Source Disclaimer
            Center(
              child: Text(
                'Calculations based on Purchasing Power Parity (PPP) methodology.\nData sources: Numbeo 2024 & World Bank Estimates.\nExchange rates provided for estimation only.',
                style: TextStyle(color: Colors.grey[500], fontSize: 11, fontStyle: FontStyle.italic),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  void _showInfoDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('About This Calculator'),
        content: const SingleChildScrollView(
          child: Text(
            'This calculator compares the purchasing power of your salary, '
            'not just the exchange rate conversion.\n\n'
            'It factors in:\n'
            '• Housing costs\n'
            '• Groceries & food\n'
            '• Transportation\n'
            '• Utilities\n'
            '• Healthcare\n'
            '• Entertainment\n\n'
            'Data is updated quarterly based on local surveys '
            'and expatriate feedback.\n\n'
            'Note: Individual costs vary significantly based on lifestyle choices.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }
}

class _CityData {
  final String name;
  final String country;
  final String flag;
  final String currency;
  final double rentAverage;
  final double groceriesAverage;
  final double transportAverage;
  final double utilitiesAverage;
  final double diningAverage;
  final double healthcareAverage;
  final double entertainmentAverage;

  _CityData({
    required this.name,
    required this.country,
    required this.flag,
    required this.currency,
    required this.rentAverage,
    required this.groceriesAverage,
    required this.transportAverage,
    required this.utilitiesAverage,
    required this.diningAverage,
    required this.healthcareAverage,
    required this.entertainmentAverage,
  });

  double get totalMonthlyCost =>
      rentAverage +
      groceriesAverage +
      transportAverage +
      utilitiesAverage +
      diningAverage +
      healthcareAverage +
      entertainmentAverage;
}

class _CitySelector extends StatelessWidget {
  final String label;
  final String selectedCity;
  final List<String> cities;
  final Map<String, _CityData> cityData;
  final ValueChanged<String> onChanged;
  final bool enabled;

  const _CitySelector({
    required this.label,
    required this.selectedCity,
    required this.cities,
    required this.cityData,
    required this.onChanged,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final city = cityData[selectedCity]!;
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
            const SizedBox(height: 8),
            InkWell(
              onTap: enabled
                  ? () {
                      showModalBottomSheet(
                        context: context,
                        builder: (context) => Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Padding(
                              padding: EdgeInsets.all(16),
                              child: Text(
                                'Select City',
                                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                              ),
                            ),
                            ...cities.map((c) {
                              final data = cityData[c]!;
                              return ListTile(
                                leading: Text(data.flag, style: const TextStyle(fontSize: 24)),
                                title: Text(data.name),
                                subtitle: Text(data.country),
                                trailing: selectedCity == c
                                    ? const Icon(Icons.check, color: AppTheme.primaryGreen)
                                    : null,
                                onTap: () {
                                  onChanged(c);
                                  Navigator.pop(context);
                                },
                              );
                            }),
                            const SizedBox(height: 16),
                          ],
                        ),
                      );
                    }
                  : null,
              child: Row(
                children: [
                  Text(city.flag, style: const TextStyle(fontSize: 24)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          city.name,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          city.country,
                          style: TextStyle(color: Colors.grey[600], fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  if (enabled) const Icon(Icons.keyboard_arrow_down),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CostComparisonRow extends StatelessWidget {
  final String category;
  final double fromCost;
  final double toCost;
  final String fromCity;
  final String toCity;

  const _CostComparisonRow({
    required this.category,
    required this.fromCost,
    required this.toCost,
    required this.fromCity,
    required this.toCity,
  });

  @override
  Widget build(BuildContext context) {
    final difference = ((toCost - fromCost) / fromCost * 100);
    final isLower = toCost < fromCost;
    final currencyFormat = NumberFormat.currency(symbol: '\$', decimalDigits: 0);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text(category, style: const TextStyle(fontSize: 13)),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  currencyFormat.format(fromCost),
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
                const SizedBox(height: 4),
                Stack(
                  children: [
                    Container(
                      height: 8,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    FractionallySizedBox(
                      widthFactor: fromCost / 3000,
                      child: Container(
                        height: 8,
                        decoration: BoxDecoration(
                          color: Colors.grey[400],
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.arrow_forward, size: 16, color: Colors.grey),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      currencyFormat.format(toCost),
                      style: TextStyle(
                        color: isLower ? AppTheme.primaryGreen : AppTheme.primaryRed,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${isLower ? '' : '+'}${difference.toStringAsFixed(0)}%',
                      style: TextStyle(
                        color: isLower ? AppTheme.primaryGreen : AppTheme.primaryRed,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Stack(
                  children: [
                    Container(
                      height: 8,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    FractionallySizedBox(
                      widthFactor: toCost / 3000,
                      child: Container(
                        height: 8,
                        decoration: BoxDecoration(
                          color: isLower ? AppTheme.primaryGreen : AppTheme.primaryRed,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
