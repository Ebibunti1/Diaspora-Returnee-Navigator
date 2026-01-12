import 'package:equatable/equatable.dart';

enum ReturnPurpose {
  employment,
  investment,
  ngo,
  startup,
  entrepreneurship,
  family,
  retirement,
  other,
}

enum OriginCountry {
  usa,
  uk,
  canada,
  germany,
  uae,
  saudiArabia,
  sweden,
  norway,
  australia,
  southAfrica,
  other,
}

enum IndustrySector {
  technology,
  manufacturing,
  healthcare,
  agriculture,
  finance,
  education,
  hospitality,
  realEstate,
  ngo,
  consulting,
  retail,
  other,
}

enum SubscriptionTier {
  free,
  basic,
  premium,
  lifetime,
  enterprise,
}

class UserProfile extends Equatable {
  final String id;
  final String email;
  final String fullName;
  final String? amharicName;
  final String? phoneNumber;
  final String? profileImageUrl;
  final OriginCountry originCountry;
  final String? originCity;
  final ReturnPurpose returnPurpose;
  final IndustrySector industrySector;
  final int plannedStayMonths; // 0 means permanent
  final DateTime? plannedReturnDate;
  final bool hasEthiopianOriginId;
  final bool hasForeignPassport;
  final SubscriptionTier subscriptionTier;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Map<String, dynamic>? preferences;
  
  const UserProfile({
    required this.id,
    required this.email,
    required this.fullName,
    this.amharicName,
    this.phoneNumber,
    this.profileImageUrl,
    required this.originCountry,
    this.originCity,
    required this.returnPurpose,
    required this.industrySector,
    required this.plannedStayMonths,
    this.plannedReturnDate,
    this.hasEthiopianOriginId = false,
    this.hasForeignPassport = true,
    this.subscriptionTier = SubscriptionTier.free,
    required this.createdAt,
    required this.updatedAt,
    this.preferences,
  });
  
  bool get isPremium => subscriptionTier != SubscriptionTier.free;
  
  String get originCountryDisplayName {
    switch (originCountry) {
      case OriginCountry.usa:
        return 'United States';
      case OriginCountry.uk:
        return 'United Kingdom';
      case OriginCountry.canada:
        return 'Canada';
      case OriginCountry.germany:
        return 'Germany';
      case OriginCountry.uae:
        return 'United Arab Emirates';
      case OriginCountry.saudiArabia:
        return 'Saudi Arabia';
      case OriginCountry.sweden:
        return 'Sweden';
      case OriginCountry.norway:
        return 'Norway';
      case OriginCountry.australia:
        return 'Australia';
      case OriginCountry.southAfrica:
        return 'South Africa';
      case OriginCountry.other:
        return 'Other';
    }
  }
  
  String get returnPurposeDisplayName {
    switch (returnPurpose) {
      case ReturnPurpose.employment:
        return 'Employment';
      case ReturnPurpose.investment:
        return 'Investment';
      case ReturnPurpose.ngo:
        return 'NGO / Non-Profit';
      case ReturnPurpose.startup:
        return 'Start a Business';
      case ReturnPurpose.entrepreneurship:
        return 'Entrepreneurship';
      case ReturnPurpose.family:
        return 'Family Reasons';
      case ReturnPurpose.retirement:
        return 'Retirement';
      case ReturnPurpose.other:
        return 'Other';
    }
  }

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id'] as String,
      email: json['email'] as String,
      fullName: json['fullName'] as String,
      amharicName: json['amharicName'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      profileImageUrl: json['profileImageUrl'] as String?,
      originCountry: OriginCountry.values.firstWhere(
        (e) => e.name == json['originCountry'],
        orElse: () => OriginCountry.other,
      ),
      originCity: json['originCity'] as String?,
      returnPurpose: ReturnPurpose.values.firstWhere(
        (e) => e.name == json['returnPurpose'],
        orElse: () => ReturnPurpose.other,
      ),
      industrySector: IndustrySector.values.firstWhere(
        (e) => e.name == json['industrySector'],
        orElse: () => IndustrySector.other,
      ),
      plannedStayMonths: json['plannedStayMonths'] as int? ?? 0,
      plannedReturnDate: json['plannedReturnDate'] != null
          ? DateTime.parse(json['plannedReturnDate'])
          : null,
      hasEthiopianOriginId: json['hasEthiopianOriginId'] as bool? ?? false,
      hasForeignPassport: json['hasForeignPassport'] as bool? ?? true,
      subscriptionTier: SubscriptionTier.values.firstWhere(
        (e) => e.name == json['subscriptionTier'],
        orElse: () => SubscriptionTier.free,
      ),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      preferences: json['preferences'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'fullName': fullName,
      'amharicName': amharicName,
      'phoneNumber': phoneNumber,
      'profileImageUrl': profileImageUrl,
      'originCountry': originCountry.name,
      'originCity': originCity,
      'returnPurpose': returnPurpose.name,
      'industrySector': industrySector.name,
      'plannedStayMonths': plannedStayMonths,
      'plannedReturnDate': plannedReturnDate?.toIso8601String(),
      'hasEthiopianOriginId': hasEthiopianOriginId,
      'hasForeignPassport': hasForeignPassport,
      'subscriptionTier': subscriptionTier.name,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'preferences': preferences,
    };
  }

  UserProfile copyWith({
    String? id,
    String? email,
    String? fullName,
    String? amharicName,
    String? phoneNumber,
    String? profileImageUrl,
    OriginCountry? originCountry,
    String? originCity,
    ReturnPurpose? returnPurpose,
    IndustrySector? industrySector,
    int? plannedStayMonths,
    DateTime? plannedReturnDate,
    bool? hasEthiopianOriginId,
    bool? hasForeignPassport,
    SubscriptionTier? subscriptionTier,
    DateTime? createdAt,
    DateTime? updatedAt,
    Map<String, dynamic>? preferences,
  }) {
    return UserProfile(
      id: id ?? this.id,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      amharicName: amharicName ?? this.amharicName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      originCountry: originCountry ?? this.originCountry,
      originCity: originCity ?? this.originCity,
      returnPurpose: returnPurpose ?? this.returnPurpose,
      industrySector: industrySector ?? this.industrySector,
      plannedStayMonths: plannedStayMonths ?? this.plannedStayMonths,
      plannedReturnDate: plannedReturnDate ?? this.plannedReturnDate,
      hasEthiopianOriginId: hasEthiopianOriginId ?? this.hasEthiopianOriginId,
      hasForeignPassport: hasForeignPassport ?? this.hasForeignPassport,
      subscriptionTier: subscriptionTier ?? this.subscriptionTier,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      preferences: preferences ?? this.preferences,
    );
  }

  @override
  List<Object?> get props => [
    id,
    email,
    fullName,
    amharicName,
    phoneNumber,
    profileImageUrl,
    originCountry,
    originCity,
    returnPurpose,
    industrySector,
    plannedStayMonths,
    plannedReturnDate,
    hasEthiopianOriginId,
    hasForeignPassport,
    subscriptionTier,
    createdAt,
    updatedAt,
  ];
}
