import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/models/user_profile.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Mock user data - in real app would come from auth provider
    final user = UserProfile(
      id: 'user-1',
      email: 'meron@example.com',
      fullName: 'Meron Tadesse',
      amharicName: 'መሮን ታደሰ',
      originCountry: OriginCountry.usa,
      originCity: 'Washington DC',
      returnPurpose: ReturnPurpose.entrepreneurship,
      industrySector: IndustrySector.technology,
      plannedStayMonths: 0,
      plannedReturnDate: DateTime(2024, 12, 1),
      subscriptionTier: SubscriptionTier.free,
      createdAt: DateTime(2024, 1, 1),
      updatedAt: DateTime.now(),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => _showSettings(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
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
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.white,
                    child: Text(
                      user.fullName.split(' ').map((n) => n[0]).join(),
                      style: TextStyle(
                        color: AppTheme.primaryGreen,
                        fontWeight: FontWeight.bold,
                        fontSize: 28,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    user.fullName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (user.amharicName != null)
                    Text(
                      user.amharicName!,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 16,
                      ),
                    ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      _getSubscriptionLabel(user.subscriptionTier),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Upgrade banner (for free users)
            if (user.subscriptionTier == SubscriptionTier.free)
              Padding(
                padding: const EdgeInsets.all(16),
                child: _UpgradeBanner(
                  onUpgrade: () => context.go('/premium'),
                ),
              ),

            // Profile details
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Your Journey', style: AppTextStyles.heading2),
                  const SizedBox(height: 16),
                  _ProfileCard(
                    children: [
                      _ProfileRow(
                        icon: Icons.flight_takeoff,
                        label: 'Coming from',
                        value: '${user.originCity ?? ''}, ${user.originCountryDisplayName}',
                      ),
                      const Divider(),
                      _ProfileRow(
                        icon: Icons.business_center,
                        label: 'Purpose',
                        value: _getPurposeLabel(user.returnPurpose),
                      ),
                      const Divider(),
                      _ProfileRow(
                        icon: Icons.category,
                        label: 'Industry',
                        value: _getSectorLabel(user.industrySector),
                      ),
                      const Divider(),
                      _ProfileRow(
                        icon: Icons.calendar_today,
                        label: 'Planned return',
                        value: user.plannedReturnDate != null
                            ? '${user.plannedReturnDate!.month}/${user.plannedReturnDate!.year}'
                            : 'Not set',
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Progress section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Your Progress', style: AppTextStyles.heading2),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _ProgressCard(
                          icon: Icons.description,
                          label: 'Documents',
                          progress: 0.35,
                          value: '7 of 20',
                          color: AppTheme.primaryGreen,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _ProgressCard(
                          icon: Icons.play_circle_outline,
                          label: 'Videos',
                          progress: 0.2,
                          value: '4 of 20',
                          color: AppTheme.accentBlue,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _ProgressCard(
                          icon: Icons.people,
                          label: 'Mentor Sessions',
                          progress: 0.1,
                          value: '1 completed',
                          color: Colors.purple,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _ProgressCard(
                          icon: Icons.emoji_events,
                          label: 'Achievements',
                          progress: 0.15,
                          value: '3 of 20',
                          color: Colors.orange,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Menu items
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Account', style: AppTextStyles.heading2),
                  const SizedBox(height: 16),
                  _ProfileCard(
                    children: [
                      _MenuItem(
                        icon: Icons.edit,
                        label: 'Edit Profile',
                        onTap: () {},
                      ),
                      const Divider(),
                      _MenuItem(
                        icon: Icons.bookmark,
                        label: 'Saved Items',
                        onTap: () {},
                      ),
                      const Divider(),
                      _MenuItem(
                        icon: Icons.download,
                        label: 'Downloaded Content',
                        onTap: () {},
                        trailing: '12 items',
                      ),
                      const Divider(),
                      _MenuItem(
                        icon: Icons.notifications,
                        label: 'Notifications',
                        onTap: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Support', style: AppTextStyles.heading2),
                  const SizedBox(height: 16),
                  _ProfileCard(
                    children: [
                      _MenuItem(
                        icon: Icons.help,
                        label: 'Help Center',
                        onTap: () {},
                      ),
                      const Divider(),
                      _MenuItem(
                        icon: Icons.feedback,
                        label: 'Send Feedback',
                        onTap: () {},
                      ),
                      const Divider(),
                      _MenuItem(
                        icon: Icons.info,
                        label: 'About',
                        onTap: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Logout button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _showLogoutDialog(context),
                  icon: const Icon(Icons.logout, color: AppTheme.primaryRed),
                  label: const Text(
                    'Log Out',
                    style: TextStyle(color: AppTheme.primaryRed),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppTheme.primaryRed),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  String _getSubscriptionLabel(SubscriptionTier? tier) {
    switch (tier) {
      case SubscriptionTier.free:
        return '🆓 Free Plan';
      case SubscriptionTier.basic:
        return '⭐ Basic Plan';
      case SubscriptionTier.premium:
        return '👑 Premium Plan';
      case SubscriptionTier.lifetime:
        return '💎 Lifetime Member';
      default:
        return 'Free Plan';
    }
  }

  String _getPurposeLabel(ReturnPurpose? purpose) {
    switch (purpose) {
      case ReturnPurpose.entrepreneurship:
        return 'Entrepreneurship';
      case ReturnPurpose.employment:
        return 'Employment';
      case ReturnPurpose.ngo:
        return 'NGO Work';
      case ReturnPurpose.retirement:
        return 'Retirement';
      case ReturnPurpose.investment:
        return 'Investment';
      case ReturnPurpose.family:
        return 'Family';
      default:
        return 'Not specified';
    }
  }

  String _getSectorLabel(IndustrySector? sector) {
    switch (sector) {
      case IndustrySector.technology:
        return 'Technology';
      case IndustrySector.manufacturing:
        return 'Manufacturing';
      case IndustrySector.healthcare:
        return 'Healthcare';
      case IndustrySector.finance:
        return 'Finance';
      case IndustrySector.education:
        return 'Education';
      case IndustrySector.agriculture:
        return 'Agriculture';
      case IndustrySector.hospitality:
        return 'Hospitality';
      case IndustrySector.realEstate:
        return 'Real Estate';
      case IndustrySector.consulting:
        return 'Consulting';
      default:
        return 'Not specified';
    }
  }

  void _showSettings(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Settings', style: AppTextStyles.heading2),
            const SizedBox(height: 24),
            ListTile(
              leading: const Icon(Icons.language),
              title: const Text('Language'),
              trailing: const Text('English'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.dark_mode),
              title: const Text('Dark Mode'),
              trailing: Switch(value: false, onChanged: (_) {}),
            ),
            ListTile(
              leading: const Icon(Icons.offline_bolt),
              title: const Text('Offline Mode'),
              trailing: Switch(value: true, onChanged: (_) {}),
            ),
            ListTile(
              leading: const Icon(Icons.privacy_tip),
              title: const Text('Privacy Policy'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.article),
              title: const Text('Terms of Service'),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Log Out'),
        content: const Text('Are you sure you want to log out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              context.go('/login');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryRed,
            ),
            child: const Text('Log Out'),
          ),
        ],
      ),
    );
  }
}

class _UpgradeBanner extends StatelessWidget {
  final VoidCallback onUpgrade;

  const _UpgradeBanner({required this.onUpgrade});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primaryYellow.withOpacity(0.3),
            AppTheme.primaryYellow.withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.primaryYellow),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.primaryYellow,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.workspace_premium, color: Colors.black),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Upgrade to Premium',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  'Unlock all features & mentor access',
                  style: TextStyle(color: Colors.grey[700], fontSize: 13),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: onUpgrade,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryYellow,
              foregroundColor: Colors.black,
            ),
            child: const Text('Upgrade'),
          ),
        ],
      ),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  final List<Widget> children;

  const _ProfileCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(children: children),
    );
  }
}

class _ProfileRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _ProfileRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Icon(icon, color: AppTheme.primaryGreen, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProgressCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final double progress;
  final String value;
  final Color color;

  const _ProgressCard({
    required this.icon,
    required this.label,
    required this.progress,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: color.withOpacity(0.1),
            valueColor: AlwaysStoppedAnimation(color),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(color: Colors.grey[600], fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final String? trailing;

  const _MenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.grey[700]),
      title: Text(label),
      trailing: trailing != null
          ? Text(trailing!, style: TextStyle(color: Colors.grey[600]))
          : const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
