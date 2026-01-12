import 'package:equatable/equatable.dart';

enum VideoCategory {
  workplace,
  communication,
  negotiation,
  socialEtiquette,
  businessCulture,
  familyDynamics,
  dailyLife,
  language,
}

class CultureVideo extends Equatable {
  final String id;
  final String title;
  final String titleAmharic;
  final String description;
  final String? descriptionAmharic;
  final VideoCategory category;
  final String youtubeVideoId;
  final String thumbnailUrl;
  final int durationMinutes;
  final bool isPremium;
  final List<String> tags;
  final String? summaryPdfUrl;
  final bool hasAmharicSubtitles;
  final int viewCount;
  final double rating;
  final int order;
  final DateTime createdAt;

  const CultureVideo({
    required this.id,
    required this.title,
    required this.titleAmharic,
    required this.description,
    this.descriptionAmharic,
    required this.category,
    required this.youtubeVideoId,
    required this.thumbnailUrl,
    required this.durationMinutes,
    this.isPremium = false,
    this.tags = const [],
    this.summaryPdfUrl,
    this.hasAmharicSubtitles = false,
    this.viewCount = 0,
    this.rating = 0.0,
    required this.order,
    required this.createdAt,
  });

  String get categoryDisplayName {
    switch (category) {
      case VideoCategory.workplace:
        return 'Workplace Culture';
      case VideoCategory.communication:
        return 'Communication Styles';
      case VideoCategory.negotiation:
        return 'Negotiation Norms';
      case VideoCategory.socialEtiquette:
        return 'Social Etiquette';
      case VideoCategory.businessCulture:
        return 'Business Culture';
      case VideoCategory.familyDynamics:
        return 'Family Dynamics';
      case VideoCategory.dailyLife:
        return 'Daily Life';
      case VideoCategory.language:
        return 'Language Tips';
    }
  }

  String get categoryIcon {
    switch (category) {
      case VideoCategory.workplace:
        return '🏢';
      case VideoCategory.communication:
        return '💬';
      case VideoCategory.negotiation:
        return '🤝';
      case VideoCategory.socialEtiquette:
        return '☕';
      case VideoCategory.businessCulture:
        return '💼';
      case VideoCategory.familyDynamics:
        return '👨‍👩‍👧‍👦';
      case VideoCategory.dailyLife:
        return '🌅';
      case VideoCategory.language:
        return '🗣️';
    }
  }

  factory CultureVideo.fromJson(Map<String, dynamic> json) {
    return CultureVideo(
      id: json['id'] as String,
      title: json['title'] as String,
      titleAmharic: json['titleAmharic'] as String,
      description: json['description'] as String,
      descriptionAmharic: json['descriptionAmharic'] as String?,
      category: VideoCategory.values.firstWhere(
        (e) => e.name == json['category'],
      ),
      youtubeVideoId: json['youtubeVideoId'] as String,
      thumbnailUrl: json['thumbnailUrl'] as String,
      durationMinutes: json['durationMinutes'] as int,
      isPremium: json['isPremium'] as bool? ?? false,
      tags: json['tags'] != null ? List<String>.from(json['tags']) : [],
      summaryPdfUrl: json['summaryPdfUrl'] as String?,
      hasAmharicSubtitles: json['hasAmharicSubtitles'] as bool? ?? false,
      viewCount: json['viewCount'] as int? ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      order: json['order'] as int,
      createdAt: DateTime.parse(json['createdAt']),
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
      'youtubeVideoId': youtubeVideoId,
      'thumbnailUrl': thumbnailUrl,
      'durationMinutes': durationMinutes,
      'isPremium': isPremium,
      'tags': tags,
      'summaryPdfUrl': summaryPdfUrl,
      'hasAmharicSubtitles': hasAmharicSubtitles,
      'viewCount': viewCount,
      'rating': rating,
      'order': order,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [id, title, category, youtubeVideoId];
}

class VideoProgress extends Equatable {
  final String id;
  final String videoId;
  final String userId;
  final int watchedSeconds;
  final bool isCompleted;
  final DateTime lastWatchedAt;

  const VideoProgress({
    required this.id,
    required this.videoId,
    required this.userId,
    this.watchedSeconds = 0,
    this.isCompleted = false,
    required this.lastWatchedAt,
  });

  factory VideoProgress.fromJson(Map<String, dynamic> json) {
    return VideoProgress(
      id: json['id'] as String,
      videoId: json['videoId'] as String,
      userId: json['userId'] as String,
      watchedSeconds: json['watchedSeconds'] as int? ?? 0,
      isCompleted: json['isCompleted'] as bool? ?? false,
      lastWatchedAt: DateTime.parse(json['lastWatchedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'videoId': videoId,
      'userId': userId,
      'watchedSeconds': watchedSeconds,
      'isCompleted': isCompleted,
      'lastWatchedAt': lastWatchedAt.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [id, videoId, userId, isCompleted];
}
