import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/models/culture_video.dart';

class CultureScreen extends ConsumerStatefulWidget {
  const CultureScreen({super.key});

  @override
  ConsumerState<CultureScreen> createState() => _CultureScreenState();
}

class _CultureScreenState extends ConsumerState<CultureScreen> {
  VideoCategory? _selectedCategory;

  final List<CultureVideo> _videos = [
    CultureVideo(
      id: 'workplace-hierarchy',
      title: 'Understanding Workplace Hierarchy in Ethiopia',
      titleAmharic: 'በኢትዮጵያ የስራ ቦታ ተዋረድን መረዳት',
      description: 'Learn how decision-making works in Ethiopian offices, the importance of respecting seniority, and how to navigate the hierarchical structure without losing your voice.',
      category: VideoCategory.workplace,
      youtubeVideoId: 'dQw4w9WgXcQ', // Placeholder
      thumbnailUrl: '',
      durationMinutes: 7,
      isPremium: false,
      tags: ['workplace', 'hierarchy', 'management'],
      hasAmharicSubtitles: true,
      rating: 4.8,
      order: 1,
      createdAt: DateTime(2025, 1, 1),
    ),
    CultureVideo(
      id: 'yes-means-maybe',
      title: 'When "Yes" Means "Maybe": Indirect Communication',
      titleAmharic: '"አዎ" ሲባል "ምናልባት" ማለት ሲሆን',
      description: 'Ethiopians often communicate indirectly to maintain harmony. Learn to read between the lines and understand what people really mean.',
      category: VideoCategory.communication,
      youtubeVideoId: 'dQw4w9WgXcQ', // Placeholder
      thumbnailUrl: '',
      durationMinutes: 6,
      isPremium: false,
      tags: ['communication', 'culture', 'language'],
      hasAmharicSubtitles: true,
      rating: 4.9,
      order: 2,
      createdAt: DateTime(2025, 1, 1),
    ),
    CultureVideo(
      id: 'salary-negotiation',
      title: 'Salary & Contract Negotiation Norms',
      titleAmharic: 'የደሞዝ እና የውል ድርድር ደንቦች',
      description: 'Negotiating in Ethiopia is an art. Learn the cultural expectations around salary discussions, contract terms, and how to advocate for yourself respectfully.',
      category: VideoCategory.negotiation,
      youtubeVideoId: 'dQw4w9WgXcQ', // Placeholder
      thumbnailUrl: '',
      durationMinutes: 8,
      isPremium: true,
      tags: ['negotiation', 'salary', 'business'],
      hasAmharicSubtitles: true,
      rating: 4.7,
      order: 3,
      createdAt: DateTime(2025, 1, 1),
    ),
    CultureVideo(
      id: 'coffee-ceremony',
      title: 'Coffee Ceremony Etiquette & Social Signaling',
      titleAmharic: 'የቡና ሥነ-ሥርዓት እና ማህበራዊ ምልክቶች',
      description: 'The coffee ceremony is more than just drinking coffee—it\'s a social institution. Learn the etiquette, what each cup signifies, and how to participate properly.',
      category: VideoCategory.socialEtiquette,
      youtubeVideoId: 'dQw4w9WgXcQ', // Placeholder
      thumbnailUrl: '',
      durationMinutes: 5,
      isPremium: false,
      tags: ['coffee', 'social', 'tradition'],
      hasAmharicSubtitles: true,
      rating: 4.9,
      order: 4,
      createdAt: DateTime(2025, 1, 1),
    ),
    CultureVideo(
      id: 'professional-boundaries',
      title: 'Professional vs Personal Boundaries',
      titleAmharic: 'የሙያ እና የግል ድንበሮች',
      description: 'In Ethiopia, work relationships often blend with personal ones. Learn how to set boundaries while maintaining warm relationships.',
      category: VideoCategory.workplace,
      youtubeVideoId: 'dQw4w9WgXcQ', // Placeholder
      thumbnailUrl: '',
      durationMinutes: 6,
      isPremium: true,
      tags: ['boundaries', 'workplace', 'relationships'],
      hasAmharicSubtitles: true,
      rating: 4.6,
      order: 5,
      createdAt: DateTime(2025, 1, 1),
    ),
    CultureVideo(
      id: 'managing-frustration',
      title: 'Managing Frustration Without Burning Bridges',
      titleAmharic: 'ብስጭትን ሳትበሳጭ ማስተዳደር',
      description: 'Things move differently in Ethiopia. Learn strategies for managing frustration, staying patient, and getting things done without damaging relationships.',
      category: VideoCategory.communication,
      youtubeVideoId: 'dQw4w9WgXcQ', // Placeholder
      thumbnailUrl: '',
      durationMinutes: 7,
      isPremium: false,
      tags: ['patience', 'frustration', 'adaptation'],
      hasAmharicSubtitles: true,
      rating: 4.8,
      order: 6,
      createdAt: DateTime(2025, 1, 1),
    ),
    CultureVideo(
      id: 'business-meetings',
      title: 'Business Meeting Culture',
      titleAmharic: 'የንግድ ስብሰባ ባህል',
      description: 'From timing expectations to seating arrangements, learn the unwritten rules of Ethiopian business meetings.',
      category: VideoCategory.businessCulture,
      youtubeVideoId: 'dQw4w9WgXcQ', // Placeholder
      thumbnailUrl: '',
      durationMinutes: 6,
      isPremium: true,
      tags: ['meetings', 'business', 'etiquette'],
      hasAmharicSubtitles: true,
      rating: 4.5,
      order: 7,
      createdAt: DateTime(2025, 1, 1),
    ),
    CultureVideo(
      id: 'time-perception',
      title: 'Time Perception: Ethiopian Time vs Clock Time',
      titleAmharic: 'የጊዜ አረዳድ: የኢትዮጵያ ሰዓት vs ክሎክ ሰዓት',
      description: 'Ethiopia has its own calendar AND its own relationship with time. Learn to navigate "Ethiopian time" in professional and social settings.',
      category: VideoCategory.dailyLife,
      youtubeVideoId: 'dQw4w9WgXcQ', // Placeholder
      thumbnailUrl: '',
      durationMinutes: 5,
      isPremium: false,
      tags: ['time', 'culture', 'daily life'],
      hasAmharicSubtitles: true,
      rating: 4.7,
      order: 8,
      createdAt: DateTime(2025, 1, 1),
    ),
  ];

  List<CultureVideo> get _filteredVideos {
    if (_selectedCategory == null) return _videos;
    return _videos.where((v) => v.category == _selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cultural Re-Onboarding'),
        actions: [
          IconButton(
            icon: const Icon(Icons.download_outlined),
            onPressed: () {
              // Show download options
            },
            tooltip: 'Download for offline',
          ),
        ],
      ),
      body: Column(
        children: [
          // Progress header
          Container(
            padding: const EdgeInsets.all(16),
            color: AppTheme.primaryGreen.withOpacity(0.1),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryGreen,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.play_circle, color: Colors.white),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Your Learning Progress',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '3 of ${_videos.length} videos completed',
                        style: TextStyle(color: Colors.grey[600], fontSize: 13),
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: 3 / _videos.length,
                          minHeight: 6,
                          backgroundColor: Colors.grey[300],
                          valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primaryGreen),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Category filters
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                _CategoryChip(
                  label: 'All',
                  emoji: '📚',
                  isSelected: _selectedCategory == null,
                  onTap: () => setState(() => _selectedCategory = null),
                ),
                const SizedBox(width: 8),
                ...VideoCategory.values.map((category) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: _CategoryChip(
                      label: _getCategoryName(category),
                      emoji: _getCategoryEmoji(category),
                      isSelected: _selectedCategory == category,
                      onTap: () => setState(() => _selectedCategory = category),
                    ),
                  );
                }),
              ],
            ),
          ),
          
          // Video list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _filteredVideos.length,
              itemBuilder: (context, index) {
                final video = _filteredVideos[index];
                final isWatched = index < 3; // Demo: first 3 watched
                
                return _VideoCard(
                  video: video,
                  isWatched: isWatched,
                  onTap: () {
                    if (video.isPremium) {
                      // Show premium upgrade dialog
                      _showPremiumDialog(context);
                    } else {
                      context.go('/culture/video/${video.id}');
                    }
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showPremiumDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.primaryYellow.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.star, color: AppTheme.primaryYellow),
            ),
            const SizedBox(width: 12),
            const Text('Premium Content'),
          ],
        ),
        content: const Text(
          'This video is part of our premium cultural library. '
          'Upgrade to access all videos, mentor matching, and more!',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Maybe Later'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              context.go('/premium');
            },
            child: const Text('Upgrade Now'),
          ),
        ],
      ),
    );
  }

  String _getCategoryName(VideoCategory category) {
    switch (category) {
      case VideoCategory.workplace:
        return 'Workplace';
      case VideoCategory.communication:
        return 'Communication';
      case VideoCategory.negotiation:
        return 'Negotiation';
      case VideoCategory.socialEtiquette:
        return 'Social';
      case VideoCategory.businessCulture:
        return 'Business';
      case VideoCategory.familyDynamics:
        return 'Family';
      case VideoCategory.dailyLife:
        return 'Daily Life';
      case VideoCategory.language:
        return 'Language';
    }
  }

  String _getCategoryEmoji(VideoCategory category) {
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
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final String emoji;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryChip({
    required this.label,
    required this.emoji,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primaryGreen : Colors.grey[100],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Text(emoji),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey[800],
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VideoCard extends StatelessWidget {
  final CultureVideo video;
  final bool isWatched;
  final VoidCallback onTap;

  const _VideoCard({
    required this.video,
    required this.isWatched,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Thumbnail
            Stack(
              children: [
                Container(
                  height: 160,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppTheme.primaryGreen.withOpacity(0.3),
                        AppTheme.primaryGreen.withOpacity(0.1),
                      ],
                    ),
                  ),
                  child: Center(
                    child: Text(
                      video.categoryIcon,
                      style: const TextStyle(fontSize: 48),
                    ),
                  ),
                ),
                
                // Duration badge
                Positioned(
                  bottom: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      '${video.durationMinutes} min',
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ),
                
                // Watched indicator
                if (isWatched)
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryGreen,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.check, color: Colors.white, size: 14),
                          SizedBox(width: 4),
                          Text(
                            'Watched',
                            style: TextStyle(color: Colors.white, fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                  ),
                
                // Premium badge
                if (video.isPremium)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryYellow,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.star, color: Colors.black, size: 14),
                          SizedBox(width: 4),
                          Text(
                            'Premium',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                
                // Play button overlay
                Center(
                  child: Container(
                    margin: const EdgeInsets.only(top: 56),
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      video.isPremium ? Icons.lock : Icons.play_arrow,
                      color: video.isPremium ? AppTheme.primaryYellow : AppTheme.primaryGreen,
                      size: 32,
                    ),
                  ),
                ),
              ],
            ),
            
            // Content
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    video.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    video.titleAmharic,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    video.description,
                    style: TextStyle(
                      color: Colors.grey[700],
                      fontSize: 14,
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(Icons.star, size: 16, color: Colors.amber[700]),
                      const SizedBox(width: 4),
                      Text(
                        video.rating.toString(),
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                      ),
                      const SizedBox(width: 16),
                      if (video.hasAmharicSubtitles) ...[
                        Icon(Icons.subtitles, size: 16, color: Colors.grey[600]),
                        const SizedBox(width: 4),
                        Text(
                          'Amharic subs',
                          style: TextStyle(color: Colors.grey[600], fontSize: 12),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
