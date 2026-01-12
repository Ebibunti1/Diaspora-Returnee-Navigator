import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../../../../core/theme/app_theme.dart';

class VideoPlayerScreen extends ConsumerStatefulWidget {
  final String videoId;

  const VideoPlayerScreen({super.key, required this.videoId});

  @override
  ConsumerState<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends ConsumerState<VideoPlayerScreen> {
  late YoutubePlayerController _controller;
  bool _isPlayerReady = false;

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: 'dQw4w9WgXcQ', // Placeholder - would be fetched from video data
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
        enableCaption: true,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return YoutubePlayerBuilder(
      player: YoutubePlayer(
        controller: _controller,
        showVideoProgressIndicator: true,
        progressIndicatorColor: AppTheme.primaryGreen,
        onReady: () {
          setState(() => _isPlayerReady = true);
        },
      ),
      builder: (context, player) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Cultural Video'),
            actions: [
              IconButton(
                icon: const Icon(Icons.bookmark_border),
                onPressed: () {},
                tooltip: 'Save for later',
              ),
              IconButton(
                icon: const Icon(Icons.share),
                onPressed: () {},
                tooltip: 'Share',
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Video player
                player,
                
                // Video info
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Understanding Workplace Hierarchy in Ethiopia',
                        style: AppTextStyles.heading2,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'በኢትዮጵያ የስራ ቦታ ተዋረድን መረዳት',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 16),
                      
                      // Video stats
                      Row(
                        children: [
                          const Icon(Icons.access_time, size: 16, color: Colors.grey),
                          const SizedBox(width: 4),
                          Text('7 min', style: TextStyle(color: Colors.grey[600])),
                          const SizedBox(width: 24),
                          const Icon(Icons.star, size: 16, color: Colors.amber),
                          const SizedBox(width: 4),
                          Text('4.8', style: TextStyle(color: Colors.grey[600])),
                          const SizedBox(width: 24),
                          const Icon(Icons.visibility, size: 16, color: Colors.grey),
                          const SizedBox(width: 4),
                          Text('2.4K views', style: TextStyle(color: Colors.grey[600])),
                        ],
                      ),
                      const Divider(height: 32),
                      
                      // Description
                      const Text(
                        'Learn how decision-making works in Ethiopian offices, the importance '
                        'of respecting seniority, and how to navigate the hierarchical structure '
                        'without losing your voice.\n\n'
                        'This video covers:\n'
                        '• The role of age and experience in workplace dynamics\n'
                        '• How to address supervisors and colleagues\n'
                        '• When to speak up vs. when to defer\n'
                        '• Balancing Western assertiveness with Ethiopian respect norms\n'
                        '• Common mistakes returnees make',
                        style: TextStyle(height: 1.6),
                      ),
                      const SizedBox(height: 24),
                      
                      // Download summary button
                      OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.download),
                        label: const Text('Download Summary (PDF)'),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 48),
                        ),
                      ),
                      const SizedBox(height: 32),
                      
                      // Key takeaways
                      Text('Key Takeaways', style: AppTextStyles.heading3),
                      const SizedBox(height: 16),
                      _TakeawayCard(
                        number: '1',
                        title: 'Respect Hierarchy',
                        description: 'Always address seniors with proper titles and show deference in meetings.',
                      ),
                      _TakeawayCard(
                        number: '2',
                        title: 'Observe Before Acting',
                        description: 'Watch how others interact before jumping in with Western-style directness.',
                      ),
                      _TakeawayCard(
                        number: '3',
                        title: 'Build Relationships First',
                        description: 'Personal relationships often matter more than formal authority.',
                      ),
                      const SizedBox(height: 32),
                      
                      // Related videos
                      Text('Related Videos', style: AppTextStyles.heading3),
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 180,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: [
                            _RelatedVideoCard(
                              title: 'Professional vs Personal Boundaries',
                              duration: '6 min',
                              emoji: '🏢',
                            ),
                            _RelatedVideoCard(
                              title: 'Business Meeting Culture',
                              duration: '6 min',
                              emoji: '💼',
                            ),
                            _RelatedVideoCard(
                              title: 'Managing Frustration',
                              duration: '7 min',
                              emoji: '💬',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: SafeArea(
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.check),
                label: const Text('Mark as Completed'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _TakeawayCard extends StatelessWidget {
  final String number;
  final String title;
  final String description;

  const _TakeawayCard({
    required this.number,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppTheme.primaryGreen,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  number,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(color: Colors.grey[600], fontSize: 14),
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

class _RelatedVideoCard extends StatelessWidget {
  final String title;
  final String duration;
  final String emoji;

  const _RelatedVideoCard({
    required this.title,
    required this.duration,
    required this.emoji,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 12),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 80,
              color: AppTheme.primaryGreen.withOpacity(0.1),
              child: Center(
                child: Text(emoji, style: const TextStyle(fontSize: 32)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.access_time, size: 12, color: Colors.grey[600]),
                      const SizedBox(width: 4),
                      Text(
                        duration,
                        style: TextStyle(color: Colors.grey[600], fontSize: 11),
                      ),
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
