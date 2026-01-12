import 'package:equatable/equatable.dart';
import 'user_profile.dart';

enum MentorCategory {
  technology,
  manufacturing,
  ngo,
  healthcare,
  smallBusiness,
  finance,
  realEstate,
  agriculture,
  consulting,
  legal,
}

enum MentorAvailability {
  available,
  limited,
  waitlist,
  unavailable,
}

class Mentor extends Equatable {
  final String id;
  final String userId;
  final String fullName;
  final String? amharicName;
  final String profileImageUrl;
  final String bio;
  final String? bioAmharic;
  final MentorCategory category;
  final List<String> expertise;
  final OriginCountry originalCountry;
  final String? originalCity;
  final int yearsInDiaspora;
  final int yearsBackInEthiopia;
  final String currentRole;
  final String currentCompany;
  final List<String> languages;
  final MentorAvailability availability;
  final double hourlyRate; // in USD
  final bool offersFreeSessions;
  final int freeSessionsPerMonth;
  final double rating;
  final int totalSessions;
  final int totalReviews;
  final List<String> successStories;
  final String? linkedInUrl;
  final String? calendlyUrl;
  final bool isVerified;
  final bool isFeatured;
  final DateTime joinedAt;
  final Map<String, dynamic>? availabilitySchedule;

  const Mentor({
    required this.id,
    required this.userId,
    required this.fullName,
    this.amharicName,
    required this.profileImageUrl,
    required this.bio,
    this.bioAmharic,
    required this.category,
    required this.expertise,
    required this.originalCountry,
    this.originalCity,
    required this.yearsInDiaspora,
    required this.yearsBackInEthiopia,
    required this.currentRole,
    required this.currentCompany,
    required this.languages,
    required this.availability,
    required this.hourlyRate,
    this.offersFreeSessions = false,
    this.freeSessionsPerMonth = 0,
    this.rating = 0.0,
    this.totalSessions = 0,
    this.totalReviews = 0,
    this.successStories = const [],
    this.linkedInUrl,
    this.calendlyUrl,
    this.isVerified = false,
    this.isFeatured = false,
    required this.joinedAt,
    this.availabilitySchedule,
  });

  String get categoryDisplayName {
    switch (category) {
      case MentorCategory.technology:
        return 'Technology';
      case MentorCategory.manufacturing:
        return 'Manufacturing & Industry';
      case MentorCategory.ngo:
        return 'NGO & Development';
      case MentorCategory.healthcare:
        return 'Healthcare';
      case MentorCategory.smallBusiness:
        return 'Small Business';
      case MentorCategory.finance:
        return 'Finance & Banking';
      case MentorCategory.realEstate:
        return 'Real Estate';
      case MentorCategory.agriculture:
        return 'Agriculture';
      case MentorCategory.consulting:
        return 'Consulting';
      case MentorCategory.legal:
        return 'Legal';
    }
  }

  String get availabilityLabel {
    switch (availability) {
      case MentorAvailability.available:
        return 'Available';
      case MentorAvailability.limited:
        return 'Limited Slots';
      case MentorAvailability.waitlist:
        return 'Join Waitlist';
      case MentorAvailability.unavailable:
        return 'Unavailable';
    }
  }

  factory Mentor.fromJson(Map<String, dynamic> json) {
    return Mentor(
      id: json['id'] as String,
      userId: json['userId'] as String,
      fullName: json['fullName'] as String,
      amharicName: json['amharicName'] as String?,
      profileImageUrl: json['profileImageUrl'] as String,
      bio: json['bio'] as String,
      bioAmharic: json['bioAmharic'] as String?,
      category: MentorCategory.values.firstWhere(
        (e) => e.name == json['category'],
      ),
      expertise: List<String>.from(json['expertise']),
      originalCountry: OriginCountry.values.firstWhere(
        (e) => e.name == json['originalCountry'],
        orElse: () => OriginCountry.other,
      ),
      originalCity: json['originalCity'] as String?,
      yearsInDiaspora: json['yearsInDiaspora'] as int,
      yearsBackInEthiopia: json['yearsBackInEthiopia'] as int,
      currentRole: json['currentRole'] as String,
      currentCompany: json['currentCompany'] as String,
      languages: List<String>.from(json['languages']),
      availability: MentorAvailability.values.firstWhere(
        (e) => e.name == json['availability'],
      ),
      hourlyRate: (json['hourlyRate'] as num).toDouble(),
      offersFreeSessions: json['offersFreeSessions'] as bool? ?? false,
      freeSessionsPerMonth: json['freeSessionsPerMonth'] as int? ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      totalSessions: json['totalSessions'] as int? ?? 0,
      totalReviews: json['totalReviews'] as int? ?? 0,
      successStories: json['successStories'] != null
          ? List<String>.from(json['successStories'])
          : [],
      linkedInUrl: json['linkedInUrl'] as String?,
      calendlyUrl: json['calendlyUrl'] as String?,
      isVerified: json['isVerified'] as bool? ?? false,
      isFeatured: json['isFeatured'] as bool? ?? false,
      joinedAt: DateTime.parse(json['joinedAt']),
      availabilitySchedule: json['availabilitySchedule'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'fullName': fullName,
      'amharicName': amharicName,
      'profileImageUrl': profileImageUrl,
      'bio': bio,
      'bioAmharic': bioAmharic,
      'category': category.name,
      'expertise': expertise,
      'originalCountry': originalCountry.name,
      'originalCity': originalCity,
      'yearsInDiaspora': yearsInDiaspora,
      'yearsBackInEthiopia': yearsBackInEthiopia,
      'currentRole': currentRole,
      'currentCompany': currentCompany,
      'languages': languages,
      'availability': availability.name,
      'hourlyRate': hourlyRate,
      'offersFreeSessions': offersFreeSessions,
      'freeSessionsPerMonth': freeSessionsPerMonth,
      'rating': rating,
      'totalSessions': totalSessions,
      'totalReviews': totalReviews,
      'successStories': successStories,
      'linkedInUrl': linkedInUrl,
      'calendlyUrl': calendlyUrl,
      'isVerified': isVerified,
      'isFeatured': isFeatured,
      'joinedAt': joinedAt.toIso8601String(),
      'availabilitySchedule': availabilitySchedule,
    };
  }

  @override
  List<Object?> get props => [id, userId, fullName, category];
}

enum SessionStatus {
  pending,
  confirmed,
  completed,
  cancelled,
  noShow,
}

class MentorSession extends Equatable {
  final String id;
  final String mentorId;
  final String menteeId;
  final DateTime scheduledAt;
  final int durationMinutes;
  final SessionStatus status;
  final String? topic;
  final String? notes;
  final String? meetingLink;
  final double? amountPaid;
  final String? paymentId;
  final DateTime createdAt;
  final DateTime? completedAt;
  final int? menteeRating;
  final String? menteeReview;

  const MentorSession({
    required this.id,
    required this.mentorId,
    required this.menteeId,
    required this.scheduledAt,
    required this.durationMinutes,
    required this.status,
    this.topic,
    this.notes,
    this.meetingLink,
    this.amountPaid,
    this.paymentId,
    required this.createdAt,
    this.completedAt,
    this.menteeRating,
    this.menteeReview,
  });

  factory MentorSession.fromJson(Map<String, dynamic> json) {
    return MentorSession(
      id: json['id'] as String,
      mentorId: json['mentorId'] as String,
      menteeId: json['menteeId'] as String,
      scheduledAt: DateTime.parse(json['scheduledAt']),
      durationMinutes: json['durationMinutes'] as int,
      status: SessionStatus.values.firstWhere(
        (e) => e.name == json['status'],
      ),
      topic: json['topic'] as String?,
      notes: json['notes'] as String?,
      meetingLink: json['meetingLink'] as String?,
      amountPaid: (json['amountPaid'] as num?)?.toDouble(),
      paymentId: json['paymentId'] as String?,
      createdAt: DateTime.parse(json['createdAt']),
      completedAt: json['completedAt'] != null
          ? DateTime.parse(json['completedAt'])
          : null,
      menteeRating: json['menteeRating'] as int?,
      menteeReview: json['menteeReview'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'mentorId': mentorId,
      'menteeId': menteeId,
      'scheduledAt': scheduledAt.toIso8601String(),
      'durationMinutes': durationMinutes,
      'status': status.name,
      'topic': topic,
      'notes': notes,
      'meetingLink': meetingLink,
      'amountPaid': amountPaid,
      'paymentId': paymentId,
      'createdAt': createdAt.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
      'menteeRating': menteeRating,
      'menteeReview': menteeReview,
    };
  }

  @override
  List<Object?> get props => [id, mentorId, menteeId, scheduledAt, status];
}
