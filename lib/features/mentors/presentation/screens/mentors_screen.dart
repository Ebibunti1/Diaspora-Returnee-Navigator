import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/models/mentor.dart';
import '../../../../core/models/user_profile.dart';

class MentorsScreen extends ConsumerStatefulWidget {
  const MentorsScreen({super.key});

  @override
  ConsumerState<MentorsScreen> createState() => _MentorsScreenState();
}

class _MentorsScreenState extends ConsumerState<MentorsScreen> {
  MentorCategory? _selectedCategory;
  String _searchQuery = '';

  final List<Mentor> _mentors = [
    Mentor(
      id: 'mentor-1',
      userId: 'user-1',
      fullName: 'Dr. Hanna Getachew',
      amharicName: 'ዶ/ር ሀና ጌታቸው',
      profileImageUrl: '',
      bio: 'Former Google engineer who returned to Ethiopia 5 years ago. '
          'Founded a successful fintech startup in Addis. Passionate about helping '
          'tech professionals navigate the transition back home.',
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
    Mentor(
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
    Mentor(
      id: 'mentor-3',
      userId: 'user-3',
      fullName: 'Sara Mekonnen',
      amharicName: 'ሳራ መኮንን',
      profileImageUrl: '',
      bio: 'Previously worked at the World Bank in DC. Returned to lead a major '
          'NGO focused on education. Can help with NGO registration, funding, '
          'and navigating the development sector in Ethiopia.',
      category: MentorCategory.ngo,
      expertise: ['NGO Management', 'Fundraising', 'Education', 'Development'],
      originalCountry: OriginCountry.usa,
      originalCity: 'Washington DC',
      yearsInDiaspora: 18,
      yearsBackInEthiopia: 3,
      currentRole: 'Executive Director',
      currentCompany: 'Bright Future Ethiopia',
      languages: ['English', 'Amharic', 'French'],
      availability: MentorAvailability.available,
      hourlyRate: 40,
      offersFreeSessions: true,
      freeSessionsPerMonth: 3,
      rating: 4.7,
      totalSessions: 45,
      totalReviews: 32,
      isVerified: true,
      isFeatured: false,
      joinedAt: DateTime(2023, 9, 1),
    ),
    Mentor(
      id: 'mentor-4',
      userId: 'user-4',
      fullName: 'Dr. Abebe Bekele',
      amharicName: 'ዶ/ር አበበ በቀለ',
      profileImageUrl: '',
      bio: 'Cardiologist who practiced in London for 20 years. Returned to open '
          'a private clinic and teach at AAU Medical School. Can guide healthcare '
          'professionals through licensing and practice setup.',
      category: MentorCategory.healthcare,
      expertise: ['Medical Licensing', 'Private Practice', 'Medical Education'],
      originalCountry: OriginCountry.uk,
      originalCity: 'London',
      yearsInDiaspora: 20,
      yearsBackInEthiopia: 4,
      currentRole: 'Chief Medical Officer',
      currentCompany: 'Tikur Anbessa Specialized Hospital',
      languages: ['English', 'Amharic'],
      availability: MentorAvailability.waitlist,
      hourlyRate: 100,
      offersFreeSessions: false,
      freeSessionsPerMonth: 0,
      rating: 4.9,
      totalSessions: 67,
      totalReviews: 48,
      isVerified: true,
      isFeatured: true,
      joinedAt: DateTime(2022, 3, 15),
    ),
    Mentor(
      id: 'mentor-5',
      userId: 'user-5',
      fullName: 'Tigist Alemayehu',
      amharicName: 'ትግስት አለማየሁ',
      profileImageUrl: '',
      bio: 'Returned from Toronto 2 years ago to open a chain of coffee shops. '
          'Expert in small business setup, local supplier relationships, and '
          'understanding Ethiopian consumer behavior.',
      category: MentorCategory.smallBusiness,
      expertise: ['Retail', 'Food & Beverage', 'Supplier Relationships', 'Hiring'],
      originalCountry: OriginCountry.canada,
      originalCity: 'Toronto',
      yearsInDiaspora: 10,
      yearsBackInEthiopia: 2,
      currentRole: 'Owner',
      currentCompany: 'Bunna House Coffee',
      languages: ['English', 'Amharic'],
      availability: MentorAvailability.available,
      hourlyRate: 35,
      offersFreeSessions: true,
      freeSessionsPerMonth: 4,
      rating: 4.6,
      totalSessions: 28,
      totalReviews: 19,
      isVerified: true,
      isFeatured: false,
      joinedAt: DateTime(2024, 1, 1),
    ),
  ];

  List<Mentor> get _filteredMentors {
    var filtered = _mentors;
    
    if (_selectedCategory != null) {
      filtered = filtered.where((m) => m.category == _selectedCategory).toList();
    }
    
    if (_searchQuery.isNotEmpty) {
      final query = _searchQuery.toLowerCase();
      filtered = filtered.where((m) =>
        m.fullName.toLowerCase().contains(query) ||
        m.expertise.any((e) => e.toLowerCase().contains(query)) ||
        m.bio.toLowerCase().contains(query)
      ).toList();
    }
    
    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final featuredMentors = _mentors.where((m) => m.isFeatured).toList();
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Find a Mentor'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterSheet,
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          // Search bar
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverToBoxAdapter(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search by name, expertise...',
                    prefixIcon: const Icon(Icons.search, color: AppTheme.primaryGreen),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: AppTheme.primaryGreen, width: 1.5),
                    ),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () => setState(() => _searchQuery = ''),
                          )
                        : null,
                  ),
                  onChanged: (value) => setState(() => _searchQuery = value),
                ),
              ),
            ),
          ),
          
          // Premium prompt
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverToBoxAdapter(
              child: _PremiumPrompt(
                onUpgrade: () => context.go('/premium'),
              ).animate().fade(duration: 600.ms).slideY(begin: 0.2, end: 0),
            ),
          ),
          
          // Category filters
          SliverPadding(
            padding: const EdgeInsets.only(left: 16, right: 16, top: 8),
            sliver: SliverToBoxAdapter(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    _CategoryChip(
                      label: 'All',
                      icon: Icons.people,
                      isSelected: _selectedCategory == null,
                      onTap: () => setState(() => _selectedCategory = null),
                    ),
                    const SizedBox(width: 8),
                    ...MentorCategory.values.map((category) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: _CategoryChip(
                          label: _getCategoryName(category),
                          icon: _getCategoryIcon(category),
                          isSelected: _selectedCategory == category,
                          onTap: () => setState(() => _selectedCategory = category),
                        ),
                      );
                    }),
                  ].animate(interval: 50.ms).fade().slideX(begin: 0.2, end: 0),
                ),
              ),
            ),
          ),
          
          // Featured mentors (only show if no filter)
          if (_selectedCategory == null && _searchQuery.isEmpty) ...[
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              sliver: SliverToBoxAdapter(
                child: Text('Featured Mentors', style: AppTextStyles.heading3),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverToBoxAdapter(
                child: SizedBox(
                  height: 220,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: featuredMentors.length,
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      return _FeaturedMentorCard(
                        mentor: featuredMentors[index],
                        onTap: () => context.go('/mentors/${featuredMentors[index].id}'),
                      ).animate().fade(delay: (100 * index).ms).scale();
                    },
                  ),
                ),
              ),
            ),
          ],
          
          // All mentors header
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverToBoxAdapter(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _selectedCategory != null
                        ? _getCategoryName(_selectedCategory!)
                        : 'All Mentors',
                    style: AppTextStyles.heading3,
                  ),
                  Text(
                    '${_filteredMentors.length} mentors',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          ),
          
          // Mentor list
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final mentor = _filteredMentors[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: _MentorCard(
                      mentor: mentor,
                      onTap: () => context.go('/mentors/${mentor.id}'),
                    ),
                  ).animate().fade(delay: (50 * index).ms).slideY(begin: 0.1, end: 0);
                },
                childCount: _filteredMentors.length,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Filter Mentors', style: AppTextStyles.heading2),
            const SizedBox(height: 24),
            Text('Availability', style: AppTextStyles.heading3),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: [
                FilterChip(label: const Text('Available Now'), selected: false, onSelected: (_) {}),
                FilterChip(label: const Text('Free Sessions'), selected: false, onSelected: (_) {}),
              ],
            ),
            const SizedBox(height: 24),
            Text('Price Range', style: AppTextStyles.heading3),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: [
                FilterChip(label: const Text('Under \$50/hr'), selected: false, onSelected: (_) {}),
                FilterChip(label: const Text('\$50-100/hr'), selected: false, onSelected: (_) {}),
                FilterChip(label: const Text('Over \$100/hr'), selected: false, onSelected: (_) {}),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Apply Filters'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getCategoryName(MentorCategory category) {
    switch (category) {
      case MentorCategory.technology: return 'Technology';
      case MentorCategory.manufacturing: return 'Manufacturing';
      case MentorCategory.ngo: return 'NGO';
      case MentorCategory.healthcare: return 'Healthcare';
      case MentorCategory.smallBusiness: return 'Small Business';
      case MentorCategory.finance: return 'Finance';
      case MentorCategory.realEstate: return 'Real Estate';
      case MentorCategory.agriculture: return 'Agriculture';
      case MentorCategory.consulting: return 'Consulting';
      case MentorCategory.legal: return 'Legal';
    }
  }

  IconData _getCategoryIcon(MentorCategory category) {
    switch (category) {
      case MentorCategory.technology: return Icons.computer;
      case MentorCategory.manufacturing: return Icons.factory;
      case MentorCategory.ngo: return Icons.volunteer_activism;
      case MentorCategory.healthcare: return Icons.local_hospital;
      case MentorCategory.smallBusiness: return Icons.store;
      case MentorCategory.finance: return Icons.account_balance;
      case MentorCategory.realEstate: return Icons.home_work;
      case MentorCategory.agriculture: return Icons.agriculture;
      case MentorCategory.consulting: return Icons.business_center;
      case MentorCategory.legal: return Icons.gavel;
    }
  }
}

class _PremiumPrompt extends StatelessWidget {
  final VoidCallback onUpgrade;

  const _PremiumPrompt({required this.onUpgrade});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primaryYellow.withOpacity(0.2),
            AppTheme.primaryYellow.withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.primaryYellow.withOpacity(0.5)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.primaryYellow,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.star, color: Colors.black),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Unlock Mentor Access',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  'Connect 1-on-1 with verified returnees',
                  style: TextStyle(color: Colors.grey[700], fontSize: 13),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: onUpgrade,
            child: const Text('Upgrade'),
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryChip({
    required this.label,
    required this.icon,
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
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 16,
              color: isSelected ? Colors.white : Colors.grey[700],
            ),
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

class _FeaturedMentorCard extends StatelessWidget {
  final Mentor mentor;
  final VoidCallback onTap;

  const _FeaturedMentorCard({required this.mentor, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 280,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppTheme.primaryGreen.withOpacity(0.1),
              AppTheme.primaryGreen.withOpacity(0.05),
            ],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.primaryGreen.withOpacity(0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: AppTheme.primaryGreen,
                  child: Text(
                    mentor.fullName.split(' ').map((n) => n[0]).join(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              mentor.fullName,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (mentor.isVerified)
                            const Icon(Icons.verified, size: 16, color: AppTheme.accentBlue),
                        ],
                      ),
                      Text(
                        mentor.currentRole,
                        style: TextStyle(color: Colors.grey[600], fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              mentor.bio,
              style: TextStyle(color: Colors.grey[700], fontSize: 13, height: 1.4),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.star, size: 16, color: Colors.amber),
                    const SizedBox(width: 4),
                    Text(
                      '${mentor.rating}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      ' (${mentor.totalReviews})',
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getAvailabilityColor(mentor.availability).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    mentor.availabilityLabel,
                    style: TextStyle(
                      color: _getAvailabilityColor(mentor.availability),
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getAvailabilityColor(MentorAvailability availability) {
    switch (availability) {
      case MentorAvailability.available: return AppTheme.primaryGreen;
      case MentorAvailability.limited: return Colors.orange;
      case MentorAvailability.waitlist: return AppTheme.accentBlue;
      case MentorAvailability.unavailable: return Colors.grey;
    }
  }
}

class _MentorCard extends StatelessWidget {
  final Mentor mentor;
  final VoidCallback onTap;

  const _MentorCard({required this.mentor, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: AppTheme.primaryGreen.withOpacity(0.2),
                    child: Text(
                      mentor.fullName.split(' ').map((n) => n[0]).join(),
                      style: const TextStyle(
                        color: AppTheme.primaryGreen,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                mentor.fullName,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                            ),
                            if (mentor.isVerified)
                              const Padding(
                                padding: EdgeInsets.only(left: 4),
                                child: Icon(Icons.verified, size: 18, color: AppTheme.accentBlue),
                              ),
                          ],
                        ),
                        Text(
                          '${mentor.currentRole} at ${mentor.currentCompany}',
                          style: TextStyle(color: Colors.grey[600], fontSize: 13),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.star, size: 14, color: Colors.amber),
                            const SizedBox(width: 2),
                            Text(
                              '${mentor.rating}',
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '(${mentor.totalReviews} reviews)',
                              style: TextStyle(color: Colors.grey[600], fontSize: 12),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              '${mentor.yearsBackInEthiopia} yrs in Ethiopia',
                              style: TextStyle(color: Colors.grey[600], fontSize: 12),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: mentor.expertise.take(3).map((exp) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      exp,
                      style: TextStyle(color: Colors.grey[700], fontSize: 11),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      if (mentor.offersFreeSessions) ...[
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryGreen.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            'Free intro',
                            style: TextStyle(
                              color: AppTheme.primaryGreen,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                      ],
                      Text(
                        '\$${mentor.hourlyRate.toInt()}/hour',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: _getAvailabilityColor(mentor.availability).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      mentor.availabilityLabel,
                      style: TextStyle(
                        color: _getAvailabilityColor(mentor.availability),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getAvailabilityColor(MentorAvailability availability) {
    switch (availability) {
      case MentorAvailability.available: return AppTheme.primaryGreen;
      case MentorAvailability.limited: return Colors.orange;
      case MentorAvailability.waitlist: return AppTheme.accentBlue;
      case MentorAvailability.unavailable: return Colors.grey;
    }
  }
}
