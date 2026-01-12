import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/theme/app_theme.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // App bar
            SliverAppBar(
              floating: true,
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome back! 👋',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppTheme.textSecondaryLight,
                    ),
                  ),
                  const Text(
                    'Your Return Journey',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.notifications_outlined),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const CircleAvatar(
                    radius: 16,
                    backgroundColor: AppTheme.primaryGreen,
                    child: Icon(Icons.person, size: 20, color: Colors.white),
                  ),
                  onPressed: () => context.go('/profile'),
                ),
              ],
            ),
            
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  // Progress overview card
                  _ProgressOverviewCard(),
                  const SizedBox(height: 24),
                  
                  // Quick actions
                  Text('Quick Actions', style: AppTextStyles.heading3),
                  const SizedBox(height: 16),
                  _QuickActionsGrid(),
                  const SizedBox(height: 24),
                  
                  // Next steps
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Next Steps', style: AppTextStyles.heading3),
                      TextButton(
                        onPressed: () => context.go('/documents'),
                        child: const Text('View All'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _NextStepsList(),
                  const SizedBox(height: 24),
                  
                  // Recommended videos
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Prepare Culturally', style: AppTextStyles.heading3),
                      TextButton(
                        onPressed: () => context.go('/culture'),
                        child: const Text('View All'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _RecommendedVideos(),
                  const SizedBox(height: 24),
                  
                  // Featured mentors
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Featured Mentors', style: AppTextStyles.heading3),
                      TextButton(
                        onPressed: () => context.go('/mentors'),
                        child: const Text('View All'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _FeaturedMentors(),
                  const SizedBox(height: 32),
                ].animate(interval: 50.ms).fade(duration: 400.ms).slideY(begin: 0.1, end: 0, curve: Curves.easeOutQuad)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProgressOverviewCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF078930), // Primary Green
            Color(0xFF054A1A), // Darker Green for depth
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryGreen.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
            spreadRadius: 2,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            // Decorative background elements
            Positioned(
              right: -30,
              top: -30,
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              left: -20,
              bottom: -40,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: AppTheme.primaryYellow.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                children: [
                  CircularPercentIndicator(
                    radius: 50,
                    lineWidth: 10,
                    percent: 0.35,
                    animation: true,
                    animationDuration: 1200,
                    circularStrokeCap: CircularStrokeCap.round,
                    center: const Text(
                      '35%',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                      ),
                    ),
                    progressColor: AppTheme.primaryYellow,
                    backgroundColor: Colors.white.withOpacity(0.2),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Return Roadmap',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            '7 of 20 steps',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Next: Apply for Investment License',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 13,
                          ),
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
    );
  }
}

class _QuickActionsGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final actions = [
      _QuickAction(
        icon: Icons.description_rounded,
        label: 'Documents',
        color: AppTheme.primaryGreen,
        onTap: () => context.go('/documents'),
      ),
      _QuickAction(
        icon: Icons.play_circle_rounded,
        label: 'Culture',
        color: AppTheme.primaryRed,
        onTap: () => context.go('/culture'),
      ),
      _QuickAction(
        icon: Icons.attach_money_rounded,
        label: 'Salary',
        color: AppTheme.accentBlue,
        onTap: () => context.go('/salary'),
      ),
      _QuickAction(
        icon: Icons.people_rounded,
        label: 'Mentors',
        color: AppTheme.primaryYellow,
        onTap: () => context.go('/mentors'),
      ),
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: actions.asMap().entries.map((entry) {
        final index = entry.key;
        final action = entry.value;
        return Expanded(
          child: Column(
            children: [
              Container(
                height: 64,
                width: 64,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: action.onTap,
                    borderRadius: BorderRadius.circular(20),
                    child: Icon(action.icon, color: action.color, size: 28),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                action.label,
                style: AppTextStyles.bodySmall.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          )
          .animate(delay: (100 * index).ms)
          .fade()
          .scale(duration: 400.ms, curve: Curves.easeOutBack),
        );
      }).toList(),
    );
  }
}

class _QuickAction {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  _QuickAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });
}

class _NextStepsList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final steps = [
      _NextStep(
        title: 'Get Ethiopian Origin ID',
        subtitle: 'Required for banking and investment',
        icon: Icons.badge,
        priority: 'Critical',
        priorityColor: AppTheme.primaryRed,
      ),
      _NextStep(
        title: 'Apply for Investment License',
        subtitle: 'Ethiopian Investment Commission',
        icon: Icons.business,
        priority: 'High',
        priorityColor: AppTheme.primaryYellow,
      ),
      _NextStep(
        title: 'Open Bank Account',
        subtitle: 'Commercial Bank of Ethiopia',
        icon: Icons.account_balance,
        priority: 'Medium',
        priorityColor: AppTheme.accentBlue,
      ),
    ];

    return Column(
      children: steps.map((step) {
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: step.priorityColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(step.icon, color: step.priorityColor),
            ),
            title: Text(step.title, style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text(step.subtitle),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: step.priorityColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                step.priority,
                style: TextStyle(
                  color: step.priorityColor,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            onTap: () => context.go('/documents'),
          ),
        );
      }).toList(),
    );
  }
}

class _NextStep {
  final String title;
  final String subtitle;
  final IconData icon;
  final String priority;
  final Color priorityColor;

  _NextStep({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.priority,
    required this.priorityColor,
  });
}

class _RecommendedVideos extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final videos = [
      _VideoPreview(
        title: 'Workplace Hierarchy in Ethiopia',
        duration: '6 min',
        thumbnail: '🏢',
        category: 'Workplace',
      ),
      _VideoPreview(
        title: 'Coffee Ceremony Etiquette',
        duration: '5 min',
        thumbnail: '☕',
        category: 'Social',
      ),
      _VideoPreview(
        title: 'Negotiation Norms',
        duration: '7 min',
        thumbnail: '🤝',
        category: 'Business',
      ),
    ];

    return SizedBox(
      height: 160,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: videos.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final video = videos[index];
          return InkWell(
            onTap: () => context.go('/culture'),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: 200,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 80,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryGreen.withOpacity(0.1),
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                    ),
                    child: Center(
                      child: Text(video.thumbnail, style: const TextStyle(fontSize: 36)),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          video.title,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(Icons.access_time, size: 14, color: Colors.grey[600]),
                            const SizedBox(width: 4),
                            Text(
                              video.duration,
                              style: TextStyle(color: Colors.grey[600], fontSize: 12),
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
        },
      ),
    );
  }
}

class _VideoPreview {
  final String title;
  final String duration;
  final String thumbnail;
  final String category;

  _VideoPreview({
    required this.title,
    required this.duration,
    required this.thumbnail,
    required this.category,
  });
}

class _FeaturedMentors extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final mentors = [
      _MentorPreview(
        name: 'Dr. Hanna Getachew',
        role: 'Tech Entrepreneur',
        yearsBack: 5,
        rating: 4.9,
      ),
      _MentorPreview(
        name: 'Yonas Tadesse',
        role: 'Manufacturing Investor',
        yearsBack: 8,
        rating: 4.8,
      ),
      _MentorPreview(
        name: 'Sara Mekonnen',
        role: 'NGO Director',
        yearsBack: 3,
        rating: 4.7,
      ),
    ];

    return SizedBox(
      height: 140,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: mentors.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final mentor = mentors[index];
          return InkWell(
            onTap: () => context.go('/mentors'),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: 180,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 20,
                        backgroundColor: AppTheme.primaryGreen.withOpacity(0.2),
                        child: Text(
                          mentor.name.split(' ').map((n) => n[0]).join(),
                          style: const TextStyle(
                            color: AppTheme.primaryGreen,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.star, size: 14, color: Colors.amber),
                                const SizedBox(width: 2),
                                Text(
                                  mentor.rating.toString(),
                                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    mentor.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    mentor.role,
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${mentor.yearsBack} years in Ethiopia',
                    style: TextStyle(fontSize: 11, color: Colors.grey[500]),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _MentorPreview {
  final String name;
  final String role;
  final int yearsBack;
  final double rating;

  _MentorPreview({
    required this.name,
    required this.role,
    required this.yearsBack,
    required this.rating,
  });
}
