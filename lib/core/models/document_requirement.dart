import 'package:equatable/equatable.dart';
import 'user_profile.dart';

enum DocumentCategory {
  immigration,
  investment,
  employment,
  banking,
  tax,
  housing,
  business,
  education,
  healthcare,
}

enum DocumentPriority {
  critical,    // Must do first
  high,        // Important but not blocking
  medium,      // Should do
  optional,    // Nice to have
}

class DocumentRequirement extends Equatable {
  final String id;
  final String title;
  final String titleAmharic;
  final String description;
  final String? descriptionAmharic;
  final DocumentCategory category;
  final DocumentPriority priority;
  final int stepOrder;
  final List<String> requiredDocuments;
  final List<String> commonRejectionReasons;
  final String? officialWebsite;
  final String? ministryName;
  final String? ministryAddress;
  final String? estimatedProcessingTime;
  final String? estimatedCost;
  final List<String>? tips;
  final List<ReturnPurpose>? applicablePurposes;
  final List<OriginCountry>? applicableCountries;
  final bool requiresPhysicalPresence;
  final List<String>? prerequisiteDocumentIds;
  final DateTime lastUpdated;

  const DocumentRequirement({
    required this.id,
    required this.title,
    required this.titleAmharic,
    required this.description,
    this.descriptionAmharic,
    required this.category,
    required this.priority,
    required this.stepOrder,
    required this.requiredDocuments,
    this.commonRejectionReasons = const [],
    this.officialWebsite,
    this.ministryName,
    this.ministryAddress,
    this.estimatedProcessingTime,
    this.estimatedCost,
    this.tips,
    this.applicablePurposes,
    this.applicableCountries,
    this.requiresPhysicalPresence = false,
    this.prerequisiteDocumentIds,
    required this.lastUpdated,
  });

  String get categoryDisplayName {
    switch (category) {
      case DocumentCategory.immigration:
        return 'Immigration & Visa';
      case DocumentCategory.investment:
        return 'Investment License';
      case DocumentCategory.employment:
        return 'Work Permit';
      case DocumentCategory.banking:
        return 'Banking';
      case DocumentCategory.tax:
        return 'Tax Registration';
      case DocumentCategory.housing:
        return 'Housing & Property';
      case DocumentCategory.business:
        return 'Business Registration';
      case DocumentCategory.education:
        return 'Education';
      case DocumentCategory.healthcare:
        return 'Healthcare';
    }
  }

  String get priorityLabel {
    switch (priority) {
      case DocumentPriority.critical:
        return 'Critical - Do First';
      case DocumentPriority.high:
        return 'High Priority';
      case DocumentPriority.medium:
        return 'Medium Priority';
      case DocumentPriority.optional:
        return 'Optional';
    }
  }

  factory DocumentRequirement.fromJson(Map<String, dynamic> json) {
    return DocumentRequirement(
      id: json['id'] as String,
      title: json['title'] as String,
      titleAmharic: json['titleAmharic'] as String,
      description: json['description'] as String,
      descriptionAmharic: json['descriptionAmharic'] as String?,
      category: DocumentCategory.values.firstWhere(
        (e) => e.name == json['category'],
      ),
      priority: DocumentPriority.values.firstWhere(
        (e) => e.name == json['priority'],
      ),
      stepOrder: json['stepOrder'] as int,
      requiredDocuments: List<String>.from(json['requiredDocuments']),
      commonRejectionReasons: json['commonRejectionReasons'] != null
          ? List<String>.from(json['commonRejectionReasons'])
          : [],
      officialWebsite: json['officialWebsite'] as String?,
      ministryName: json['ministryName'] as String?,
      ministryAddress: json['ministryAddress'] as String?,
      estimatedProcessingTime: json['estimatedProcessingTime'] as String?,
      estimatedCost: json['estimatedCost'] as String?,
      tips: json['tips'] != null ? List<String>.from(json['tips']) : null,
      applicablePurposes: json['applicablePurposes'] != null
          ? (json['applicablePurposes'] as List)
              .map((e) => ReturnPurpose.values.firstWhere((p) => p.name == e))
              .toList()
          : null,
      applicableCountries: json['applicableCountries'] != null
          ? (json['applicableCountries'] as List)
              .map((e) => OriginCountry.values.firstWhere((c) => c.name == e))
              .toList()
          : null,
      requiresPhysicalPresence: json['requiresPhysicalPresence'] as bool? ?? false,
      prerequisiteDocumentIds: json['prerequisiteDocumentIds'] != null
          ? List<String>.from(json['prerequisiteDocumentIds'])
          : null,
      lastUpdated: DateTime.parse(json['lastUpdated']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'titleAmharic': titleAmharic,
      'description': description,
      'descriptionAmharic': descriptionAmharic,
      'category': category.name,
      'priority': priority.name,
      'stepOrder': stepOrder,
      'requiredDocuments': requiredDocuments,
      'commonRejectionReasons': commonRejectionReasons,
      'officialWebsite': officialWebsite,
      'ministryName': ministryName,
      'ministryAddress': ministryAddress,
      'estimatedProcessingTime': estimatedProcessingTime,
      'estimatedCost': estimatedCost,
      'tips': tips,
      'applicablePurposes': applicablePurposes?.map((e) => e.name).toList(),
      'applicableCountries': applicableCountries?.map((e) => e.name).toList(),
      'requiresPhysicalPresence': requiresPhysicalPresence,
      'prerequisiteDocumentIds': prerequisiteDocumentIds,
      'lastUpdated': lastUpdated.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [id, title, category, priority, stepOrder];
}

class ChecklistItem extends Equatable {
  final String id;
  final String documentId;
  final String userId;
  final bool isCompleted;
  final DateTime? completedAt;
  final String? notes;
  final List<String>? uploadedFileUrls;

  const ChecklistItem({
    required this.id,
    required this.documentId,
    required this.userId,
    this.isCompleted = false,
    this.completedAt,
    this.notes,
    this.uploadedFileUrls,
  });

  factory ChecklistItem.fromJson(Map<String, dynamic> json) {
    return ChecklistItem(
      id: json['id'] as String,
      documentId: json['documentId'] as String,
      userId: json['userId'] as String,
      isCompleted: json['isCompleted'] as bool? ?? false,
      completedAt: json['completedAt'] != null
          ? DateTime.parse(json['completedAt'])
          : null,
      notes: json['notes'] as String?,
      uploadedFileUrls: json['uploadedFileUrls'] != null
          ? List<String>.from(json['uploadedFileUrls'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'documentId': documentId,
      'userId': userId,
      'isCompleted': isCompleted,
      'completedAt': completedAt?.toIso8601String(),
      'notes': notes,
      'uploadedFileUrls': uploadedFileUrls,
    };
  }

  ChecklistItem copyWith({
    String? id,
    String? documentId,
    String? userId,
    bool? isCompleted,
    DateTime? completedAt,
    String? notes,
    List<String>? uploadedFileUrls,
  }) {
    return ChecklistItem(
      id: id ?? this.id,
      documentId: documentId ?? this.documentId,
      userId: userId ?? this.userId,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt: completedAt ?? this.completedAt,
      notes: notes ?? this.notes,
      uploadedFileUrls: uploadedFileUrls ?? this.uploadedFileUrls,
    );
  }

  @override
  List<Object?> get props => [id, documentId, userId, isCompleted];
}
