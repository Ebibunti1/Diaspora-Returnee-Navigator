import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/models/mentor.dart';
import '../../../../core/models/user_profile.dart';

class MentorDetailScreen extends ConsumerWidget {
  final String mentorId;

  const MentorDetailScreen({super.key, required this.mentorId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Mock mentor data - in real app this would come from Firestore
    final mentor = _getMockMentor(mentorId);

    if (mentor == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Mentor not found')),
      );
    }

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Header with profile
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppTheme.primaryGreen,
                      AppTheme.primaryGreen.withOpacity(0.8),
                    ],
                  ),
                ),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 40),
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.white,
                        child: Text(
                          mentor.fullName.split(' ').map((n) => n[0]).join(),
                          style: TextStyle(
                            color: AppTheme.primaryGreen,
                            fontWeight: FontWeight.bold,
                            fontSize: 32,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            mentor.fullName,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (mentor.isVerified) ...[
                            const SizedBox(width: 8),
                            const Icon(Icons.verified, color: Colors.white, size: 24),
                          ],
                        ],
                      ),
                      Text(
                        mentor.amharicName ?? '',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${mentor.currentRole} at ${mentor.currentCompany}',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.8),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Stats row
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _StatItem(
                    icon: Icons.star,
                    value: '${mentor.rating}',
                    label: 'Rating',
                    color: Colors.amber,
                  ),
                  _StatItem(
                    icon: Icons.people,
                    value: '${mentor.totalSessions}',
                    label: 'Sessions',
                    color: AppTheme.accentBlue,
                  ),
                  _StatItem(
                    icon: Icons.calendar_today,
                    value: '${mentor.yearsBackInEthiopia}',
                    label: 'Years Back',
                    color: AppTheme.primaryGreen,
                  ),
                  _StatItem(
                    icon: Icons.thumb_up,
                    value: '${mentor.totalReviews}',
                    label: 'Reviews',
                    color: Colors.purple,
                  ),
                ],
              ),
            ),
          ),

          // About section
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('About', style: AppTextStyles.heading2),
                  const SizedBox(height: 12),
                  Text(
                    mentor.bio,
                    style: TextStyle(color: Colors.grey[700], height: 1.6),
                  ),
                ],
              ),
            ),
          ),

          // Journey section
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Diaspora Journey', style: AppTextStyles.heading2),
                  const SizedBox(height: 12),
                  _JourneyCard(mentor: mentor),
                ],
              ),
            ),
          ),

          // Expertise section
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Expertise', style: AppTextStyles.heading2),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: mentor.expertise.map((exp) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryGreen.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          exp,
                          style: const TextStyle(
                            color: AppTheme.primaryGreen,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),

          // Languages section
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Languages', style: AppTextStyles.heading2),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    children: mentor.languages.map((lang) {
                      return Chip(
                        avatar: const Icon(Icons.language, size: 16),
                        label: Text(lang),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),

          // Availability section
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Availability & Pricing', style: AppTextStyles.heading2),
                  const SizedBox(height: 12),
                  _AvailabilityCard(mentor: mentor),
                ],
              ),
            ),
          ),

          // Reviews section
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Reviews', style: AppTextStyles.heading2),
                      TextButton(
                        onPressed: () {},
                        child: const Text('See all'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),

          // Sample reviews
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _ReviewCard(
                  name: 'Yared T.',
                  date: '2 weeks ago',
                  rating: 5,
                  review: 'Dr. Hanna was incredibly helpful in guiding me through '
                      'the process of setting up my tech company in Ethiopia. Her '
                      'advice on local regulations and finding talent was invaluable.',
                ),
                const SizedBox(height: 12),
                _ReviewCard(
                  name: 'Meron K.',
                  date: '1 month ago',
                  rating: 5,
                  review: 'Amazing mentor! She really understands the challenges of '
                      'returning after many years abroad. Very practical advice.',
                ),
                const SizedBox(height: 100), // Space for bottom button
              ]),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (mentor.offersFreeSessions)
                      const Text(
                        'Free intro session available',
                        style: TextStyle(
                          color: AppTheme.primaryGreen,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    Text(
                      '\$${mentor.hourlyRate.toInt()}/hour',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              ElevatedButton(
                onPressed: () => context.go('/mentors/${mentor.id}/book'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                ),
                child: const Text('Book Session'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Mentor? _getMockMentor(String id) {
    final mentors = {
      'mentor-1': Mentor(
        id: 'mentor-1',
        userId: 'user-1',
        fullName: 'Dr. Hanna Getachew',
        amharicName: 'ዶ/ር ሀና ጌታቸው',
        profileImageUrl: '',
        bio: 'Former Google engineer who returned to Ethiopia 5 years ago. '
            'Founded a successful fintech startup in Addis. Passionate about helping '
            'tech professionals navigate the transition back home. I specialize in '
            'helping people understand the local tech ecosystem, finding the right '
            'partners, and avoiding common pitfalls.',
        category: MentorCategory.technology,
        expertise: ['Software Engineering', 'Startups', 'Fintech', 'Product Management'],
        originalCountry: OriginCountry.usa,
        originalCity: 'San Francisco',
        yearsInDiaspora: 15,
        yearsBackInEthiopia: 5,
        currentRole: 'CEO & Founder',
        currentCompany: 'EthioPay Technologies',
        languages: ['English', 'Amharic', 'Tigrinya'],
        availability: MentorAvailability.available,
        hourlyRate: 50,
        offersFreeSessions: true,
        freeSessionsPerMonth: 2,
        rating: 4.9,
        totalSessions: 87,
        totalReviews: 52,
        isVerified: true,
        isFeatured: true,
        joinedAt: DateTime(2023, 1, 15),
      ),
      'mentor-2': Mentor(
        id: 'mentor-2',
        userId: 'user-2',
        fullName: 'Yonas Tadesse',
        amharicName: 'ዮናስ ታደሰ',
        profileImageUrl: '',
        bio: 'Returned from Dubai 8 years ago to invest in manufacturing. '
            'Now runs 3 factories employing over 500 people. Expert in navigating '
            'Ethiopian business regulations and finding the right partners.',
        category: MentorCategory.manufacturing,
        expertise: ['Manufacturing', 'Import/Export', 'Business Registration', 'Hiring'],
        originalCountry: OriginCountry.uae,
        originalCity: 'Dubai',
        yearsInDiaspora: 12,
        yearsBackInEthiopia: 8,
        currentRole: 'Managing Director',
        currentCompany: 'Ethiopian Textiles PLC',
        languages: ['English', 'Amharic', 'Arabic'],
        availability: MentorAvailability.limited,
        hourlyRate: 75,
        offersFreeSessions: true,
        freeSessionsPerMonth: 1,
        rating: 4.8,
        totalSessions: 124,
        totalReviews: 89,
        isVerified: true,
        isFeatured: true,
        joinedAt: DateTime(2022, 6, 1),
      ),
    };

    return mentors[id];
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;

  const _StatItem({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        Text(
          label,
          style: TextStyle(color: Colors.grey[600], fontSize: 12),
        ),
      ],
    );
  }
}

class _JourneyCard extends StatelessWidget {
  final Mentor mentor;

  const _JourneyCard({required this.mentor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.flight_takeoff, color: AppTheme.accentBlue),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Lived in ${mentor.originalCity}, ${mentor.originalCountry.name.toUpperCase()}',
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                    Text(
                      '${mentor.yearsInDiaspora} years in diaspora',
                      style: TextStyle(color: Colors.grey[600], fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.only(left: 12),
            child: Divider(height: 24),
          ),
          Row(
            children: [
              const Icon(Icons.flight_land, color: AppTheme.primaryGreen),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Returned to Ethiopia',
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                    Text(
                      '${mentor.yearsBackInEthiopia} years ago',
                      style: TextStyle(color: Colors.grey[600], fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AvailabilityCard extends StatelessWidget {
  final Mentor mentor;

  const _AvailabilityCard({required this.mentor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Status'),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: _getAvailabilityColor(mentor.availability).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  mentor.availabilityLabel,
                  style: TextStyle(
                    color: _getAvailabilityColor(mentor.availability),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const Divider(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Hourly Rate'),
              Text(
                '\$${mentor.hourlyRate.toInt()}/hour',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),
          if (mentor.offersFreeSessions) ...[
            const Divider(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Free Sessions'),
                Text(
                  '${mentor.freeSessionsPerMonth} per month',
                  style: const TextStyle(
                    color: AppTheme.primaryGreen,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Color _getAvailabilityColor(MentorAvailability availability) {
    switch (availability) {
      case MentorAvailability.available:
        return AppTheme.primaryGreen;
      case MentorAvailability.limited:
        return Colors.orange;
      case MentorAvailability.waitlist:
        return AppTheme.accentBlue;
      case MentorAvailability.unavailable:
        return Colors.grey;
    }
  }
}

class _ReviewCard extends StatelessWidget {
  final String name;
  final String date;
  final int rating;
  final String review;

  const _ReviewCard({
    required this.name,
    required this.date,
    required this.rating,
    required this.review,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(date, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: List.generate(5, (index) {
              return Icon(
                index < rating ? Icons.star : Icons.star_border,
                color: Colors.amber,
                size: 16,
              );
            }),
          ),
          const SizedBox(height: 8),
          Text(
            review,
            style: TextStyle(color: Colors.grey[700], height: 1.5),
          ),
        ],
      ),
    );
  }
}
