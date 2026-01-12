import 'package:equatable/equatable.dart';

class City extends Equatable {
  final String id;
  final String name;
  final String country;
  final String countryCode;
  final String currencyCode;
  final String currencySymbol;
  final double exchangeRateToUsd;
  final CostOfLivingData costOfLiving;

  const City({
    required this.id,
    required this.name,
    required this.country,
    required this.countryCode,
    required this.currencyCode,
    required this.currencySymbol,
    required this.exchangeRateToUsd,
    required this.costOfLiving,
  });

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      id: json['id'] as String,
      name: json['name'] as String,
      country: json['country'] as String,
      countryCode: json['countryCode'] as String,
      currencyCode: json['currencyCode'] as String,
      currencySymbol: json['currencySymbol'] as String,
      exchangeRateToUsd: (json['exchangeRateToUsd'] as num).toDouble(),
      costOfLiving: CostOfLivingData.fromJson(json['costOfLiving']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'country': country,
      'countryCode': countryCode,
      'currencyCode': currencyCode,
      'currencySymbol': currencySymbol,
      'exchangeRateToUsd': exchangeRateToUsd,
      'costOfLiving': costOfLiving.toJson(),
    };
  }

  @override
  List<Object?> get props => [id, name, country];
}

class CostOfLivingData extends Equatable {
  // Housing (monthly)
  final RangeData rentStudio;
  final RangeData rentOneBedroom;
  final RangeData rentTwoBedroom;
  final RangeData rentThreeBedroom;
  final RangeData rentLuxury;
  
  // Utilities (monthly)
  final double electricityBasic;
  final double water;
  final double internet;
  final double mobileData;
  
  // Transportation (monthly)
  final double publicTransportPass;
  final double taxiPerKm;
  final double gasolinePerLiter;
  final double carInsurance;
  
  // Food & Groceries
  final double groceriesBasicMonthly;
  final double mealInexpensiveRestaurant;
  final double mealMidRangeRestaurant;
  final double coffeeAtCafe;
  final double localBeer;
  final double importedBeer;
  
  // Education (annual)
  final RangeData internationalSchoolAnnual;
  final RangeData privateSchoolAnnual;
  final RangeData publicSchoolAnnual;
  final RangeData preschoolMonthly;
  
  // Healthcare
  final double doctorVisit;
  final double privateHealthInsuranceMonthly;
  
  // Entertainment
  final double gymMembershipMonthly;
  final double cinemaTicket;
  
  // Household
  final double domesticHelperMonthly;
  final double laundryPerKg;

  const CostOfLivingData({
    required this.rentStudio,
    required this.rentOneBedroom,
    required this.rentTwoBedroom,
    required this.rentThreeBedroom,
    required this.rentLuxury,
    required this.electricityBasic,
    required this.water,
    required this.internet,
    required this.mobileData,
    required this.publicTransportPass,
    required this.taxiPerKm,
    required this.gasolinePerLiter,
    required this.carInsurance,
    required this.groceriesBasicMonthly,
    required this.mealInexpensiveRestaurant,
    required this.mealMidRangeRestaurant,
    required this.coffeeAtCafe,
    required this.localBeer,
    required this.importedBeer,
    required this.internationalSchoolAnnual,
    required this.privateSchoolAnnual,
    required this.publicSchoolAnnual,
    required this.preschoolMonthly,
    required this.doctorVisit,
    required this.privateHealthInsuranceMonthly,
    required this.gymMembershipMonthly,
    required this.cinemaTicket,
    required this.domesticHelperMonthly,
    required this.laundryPerKg,
  });

  factory CostOfLivingData.fromJson(Map<String, dynamic> json) {
    return CostOfLivingData(
      rentStudio: RangeData.fromJson(json['rentStudio']),
      rentOneBedroom: RangeData.fromJson(json['rentOneBedroom']),
      rentTwoBedroom: RangeData.fromJson(json['rentTwoBedroom']),
      rentThreeBedroom: RangeData.fromJson(json['rentThreeBedroom']),
      rentLuxury: RangeData.fromJson(json['rentLuxury']),
      electricityBasic: (json['electricityBasic'] as num).toDouble(),
      water: (json['water'] as num).toDouble(),
      internet: (json['internet'] as num).toDouble(),
      mobileData: (json['mobileData'] as num).toDouble(),
      publicTransportPass: (json['publicTransportPass'] as num).toDouble(),
      taxiPerKm: (json['taxiPerKm'] as num).toDouble(),
      gasolinePerLiter: (json['gasolinePerLiter'] as num).toDouble(),
      carInsurance: (json['carInsurance'] as num).toDouble(),
      groceriesBasicMonthly: (json['groceriesBasicMonthly'] as num).toDouble(),
      mealInexpensiveRestaurant: (json['mealInexpensiveRestaurant'] as num).toDouble(),
      mealMidRangeRestaurant: (json['mealMidRangeRestaurant'] as num).toDouble(),
      coffeeAtCafe: (json['coffeeAtCafe'] as num).toDouble(),
      localBeer: (json['localBeer'] as num).toDouble(),
      importedBeer: (json['importedBeer'] as num).toDouble(),
      internationalSchoolAnnual: RangeData.fromJson(json['internationalSchoolAnnual']),
      privateSchoolAnnual: RangeData.fromJson(json['privateSchoolAnnual']),
      publicSchoolAnnual: RangeData.fromJson(json['publicSchoolAnnual']),
      preschoolMonthly: RangeData.fromJson(json['preschoolMonthly']),
      doctorVisit: (json['doctorVisit'] as num).toDouble(),
      privateHealthInsuranceMonthly: (json['privateHealthInsuranceMonthly'] as num).toDouble(),
      gymMembershipMonthly: (json['gymMembershipMonthly'] as num).toDouble(),
      cinemaTicket: (json['cinemaTicket'] as num).toDouble(),
      domesticHelperMonthly: (json['domesticHelperMonthly'] as num).toDouble(),
      laundryPerKg: (json['laundryPerKg'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'rentStudio': rentStudio.toJson(),
      'rentOneBedroom': rentOneBedroom.toJson(),
      'rentTwoBedroom': rentTwoBedroom.toJson(),
      'rentThreeBedroom': rentThreeBedroom.toJson(),
      'rentLuxury': rentLuxury.toJson(),
      'electricityBasic': electricityBasic,
      'water': water,
      'internet': internet,
      'mobileData': mobileData,
      'publicTransportPass': publicTransportPass,
      'taxiPerKm': taxiPerKm,
      'gasolinePerLiter': gasolinePerLiter,
      'carInsurance': carInsurance,
      'groceriesBasicMonthly': groceriesBasicMonthly,
      'mealInexpensiveRestaurant': mealInexpensiveRestaurant,
      'mealMidRangeRestaurant': mealMidRangeRestaurant,
      'coffeeAtCafe': coffeeAtCafe,
      'localBeer': localBeer,
      'importedBeer': importedBeer,
      'internationalSchoolAnnual': internationalSchoolAnnual.toJson(),
      'privateSchoolAnnual': privateSchoolAnnual.toJson(),
      'publicSchoolAnnual': publicSchoolAnnual.toJson(),
      'preschoolMonthly': preschoolMonthly.toJson(),
      'doctorVisit': doctorVisit,
      'privateHealthInsuranceMonthly': privateHealthInsuranceMonthly,
      'gymMembershipMonthly': gymMembershipMonthly,
      'cinemaTicket': cinemaTicket,
      'domesticHelperMonthly': domesticHelperMonthly,
      'laundryPerKg': laundryPerKg,
    };
  }

  @override
  List<Object?> get props => [rentOneBedroom, groceriesBasicMonthly];
}

class RangeData extends Equatable {
  final double min;
  final double max;
  final double average;
  final String? note;

  const RangeData({
    required this.min,
    required this.max,
    required this.average,
    this.note,
  });

  factory RangeData.fromJson(Map<String, dynamic> json) {
    return RangeData(
      min: (json['min'] as num).toDouble(),
      max: (json['max'] as num).toDouble(),
      average: (json['average'] as num).toDouble(),
      note: json['note'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'min': min,
      'max': max,
      'average': average,
      'note': note,
    };
  }

  @override
  List<Object?> get props => [min, max, average];
}

class SalaryComparison extends Equatable {
  final City fromCity;
  final City toCity;
  final double originalSalary;
  final double equivalentSalary;
  final double purchasingPowerRatio;
  final Map<String, ComparisonItem> breakdown;

  const SalaryComparison({
    required this.fromCity,
    required this.toCity,
    required this.originalSalary,
    required this.equivalentSalary,
    required this.purchasingPowerRatio,
    required this.breakdown,
  });

  double get salaryDifferencePercent =>
      ((equivalentSalary - originalSalary) / originalSalary) * 100;

  @override
  List<Object?> get props => [fromCity, toCity, originalSalary, equivalentSalary];
}

class ComparisonItem extends Equatable {
  final String category;
  final double fromCityCost;
  final double toCityCost;
  final double differencePercent;
  final String insight;

  const ComparisonItem({
    required this.category,
    required this.fromCityCost,
    required this.toCityCost,
    required this.differencePercent,
    required this.insight,
  });

  @override
  List<Object?> get props => [category, fromCityCost, toCityCost];
}
