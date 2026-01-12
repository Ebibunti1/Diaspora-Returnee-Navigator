import 'package:flutter_riverpod/flutter_riverpod.dart';

// Provider for the Salary Service
final salaryServiceProvider = Provider<SalaryService>((ref) {
  return SalaryService();
});

class SalaryService {
  // Purchasing Power Parity (PPP) indices (Base: NYC/US = 1.0)
  // Source: Numbeo 2024 & World Bank open data estimates
  // Lower index = cheaper cost of living = higher purchasing power
  static const Map<String, double> _pppIndices = {
    'Washington DC': 0.92,
    'New York': 1.0, 
    'London': 0.90,
    'Dubai': 0.75,
    'Toronto': 0.85,
    'Berlin': 0.78,
    'Addis Ababa': 0.32,  // Significantly lower cost of living
    'Nairobi': 0.38,
    'Johannesburg': 0.42,
  };

  // Exchange Rates (approximate, should ideally be fetched from API)
  static const Map<String, double> _exchangeRatesToUSD = {
    'USD': 1.0,
    'GBP': 1.27, // 1 GBP = 1.27 USD
    'AED': 0.27, // 1 AED = 0.27 USD
    'CAD': 0.74, // 1 CAD = 0.74 USD
    'EUR': 1.08, // 1 EUR = 1.08 USD
    'ETB': 0.0085, // 1 ETB = 0.0085 USD (Official) - Black market varies
    'KES': 0.0065,
    'ZAR': 0.053,
  };

  /// Calculate equivalent salary with currency conversion
  double calculateEquivalentSalary({
    required double sourceAmount,
    required String sourceCity,
    required String targetCity,
    required String sourceCurrency,
    required String targetCurrency,
  }) {
    final sourcePPP = _pppIndices[sourceCity] ?? 1.0;
    final targetPPP = _pppIndices[targetCity] ?? 0.32;
    
    // 1. Convert source amount to USD
    final sourceRate = _exchangeRatesToUSD[sourceCurrency] ?? 1.0;
    final usdAmount = sourceAmount * sourceRate;

    // 2. Adjust for Purchasing Power (PPP)
    // How much USD do I need in target city to match the lifestyle of [usdAmount] in source city?
    final equivalentUsd = usdAmount * (targetPPP / sourcePPP);

    // 3. Convert equivalent USD to target currency
    final targetRate = _exchangeRatesToUSD[targetCurrency] ?? 1.0;
    
    // specific formatting/rounding is handled by UI
    return equivalentUsd / targetRate;
  }

  /// Calculate Purchasing Power Multiplier
  /// e.g. 2.5x means your money goes 2.5 times further
  double calculatePurchasingPowerMultiplier({
    required String sourceCity,
    required String targetCity,
  }) {
    final sourcePPP = _pppIndices[sourceCity] ?? 1.0;
    final targetPPP = _pppIndices[targetCity] ?? 0.32;
    
    return sourcePPP / targetPPP;
  }
}
