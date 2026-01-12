import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class PremiumScreen extends ConsumerStatefulWidget {
  const PremiumScreen({super.key});

  @override
  ConsumerState<PremiumScreen> createState() => _PremiumScreenState();
}

class _PremiumScreenState extends ConsumerState<PremiumScreen> {
  String _selectedPlan = 'annual';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Header
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppTheme.primaryGreen,
                      AppTheme.primaryGreen.withOpacity(0.8),
                      AppTheme.accentBlue,
                    ],
                  ),
                ),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 40),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryYellow,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.workspace_premium,
                          size: 40,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Upgrade to Premium',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Unlock your full return journey',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Features comparison
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('What you get', style: AppTextStyles.heading2),
                  const SizedBox(height: 16),
                  _FeatureComparison(),
                ],
              ),
            ),
          ),

          // Plan selection
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Choose your plan', style: AppTextStyles.heading2),
                  const SizedBox(height: 16),
                  _PlanCard(
                    title: 'Annual',
                    price: '\$49.99',
                    period: '/year',
                    savings: 'Save 58%',
                    monthlyEquivalent: '\$4.17/mo',
                    isSelected: _selectedPlan == 'annual',
                    isBestValue: true,
                    onTap: () => setState(() => _selectedPlan = 'annual'),
                  ),
                  const SizedBox(height: 12),
                  _PlanCard(
                    title: 'Monthly',
                    price: '\$9.99',
                    period: '/month',
                    isSelected: _selectedPlan == 'monthly',
                    onTap: () => setState(() => _selectedPlan = 'monthly'),
                  ),
                  const SizedBox(height: 12),
                  _PlanCard(
                    title: 'Lifetime',
                    price: '\$149.99',
                    period: 'one-time',
                    savings: 'Best for long-term',
                    isSelected: _selectedPlan == 'lifetime',
                    onTap: () => setState(() => _selectedPlan = 'lifetime'),
                  ),
                ],
              ),
            ),
          ),

          // Testimonials
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Text('What returnees say', style: AppTextStyles.heading2),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 160,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: const [
                        _TestimonialCard(
                          name: 'Yohannes M.',
                          location: 'From USA → Addis',
                          quote: 'The mentor matching alone was worth the subscription. '
                              'Connected me with someone who had done exactly what I wanted to do.',
                        ),
                        SizedBox(width: 12),
                        _TestimonialCard(
                          name: 'Sara T.',
                          location: 'From UK → Hawassa',
                          quote: 'Downloaded all the cultural videos for my flight. '
                              'Felt so much more prepared when I landed.',
                        ),
                        SizedBox(width: 12),
                        _TestimonialCard(
                          name: 'Dawit K.',
                          location: 'From Canada → Bahir Dar',
                          quote: 'The salary comparison tool helped me negotiate '
                              'a fair package. Paid for the subscription 100x over.',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // FAQ
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Frequently Asked', style: AppTextStyles.heading2),
                  const SizedBox(height: 16),
                  _FAQItem(
                    question: 'Can I cancel anytime?',
                    answer: 'Yes! You can cancel your subscription anytime. '
                        'You\'ll continue to have access until the end of your billing period.',
                  ),
                  _FAQItem(
                    question: 'Is my payment secure?',
                    answer: 'Absolutely. We use industry-standard encryption and '
                        'never store your full card details. Payments are processed by Stripe.',
                  ),
                  _FAQItem(
                    question: 'What happens to my data if I cancel?',
                    answer: 'Your progress and saved items remain on your account. '
                        'You just lose access to premium features until you resubscribe.',
                  ),
                  _FAQItem(
                    question: 'Can I switch plans later?',
                    answer: 'Yes, you can upgrade or downgrade your plan at any time. '
                        'If you upgrade, you\'ll get credit for your remaining time.',
                  ),
                ],
              ),
            ),
          ),

          // Bottom spacing
          const SliverToBoxAdapter(
            child: SizedBox(height: 100),
          ),
        ],
      ),
      bottomNavigationBar: _BottomBar(
        selectedPlan: _selectedPlan,
        onSubscribe: _handleSubscribe,
      ),
    );
  }

  void _handleSubscribe() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text('Processing...'),
          ],
        ),
      ),
    );

    // Simulate payment processing
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pop(context);
      _showSuccessDialog();
    });
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.primaryGreen.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle,
                color: AppTheme.primaryGreen,
                size: 48,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Welcome to Premium!',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'You now have access to all premium features. '
              'Start exploring your full return journey!',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[600]),
            ),
          ],
        ),
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                context.go('/home');
              },
              child: const Text('Start Exploring'),
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureComparison extends StatelessWidget {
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
        children: const [
          _FeatureRow(
            feature: 'Document Checklist',
            free: true,
            premium: true,
          ),
          Divider(),
          _FeatureRow(
            feature: 'Basic Salary Data',
            free: true,
            premium: true,
          ),
          Divider(),
          _FeatureRow(
            feature: 'Sample Cultural Videos',
            free: true,
            premium: true,
            freeLimit: '5 videos',
          ),
          Divider(),
          _FeatureRow(
            feature: 'Full Video Library',
            free: false,
            premium: true,
            premiumValue: '50+ videos',
          ),
          Divider(),
          _FeatureRow(
            feature: 'Offline Downloads',
            free: false,
            premium: true,
          ),
          Divider(),
          _FeatureRow(
            feature: 'Detailed Cost Breakdown',
            free: false,
            premium: true,
          ),
          Divider(),
          _FeatureRow(
            feature: 'Mentor Matching',
            free: false,
            premium: true,
          ),
          Divider(),
          _FeatureRow(
            feature: '1-on-1 Mentor Sessions',
            free: false,
            premium: true,
            premiumValue: 'Unlimited',
          ),
          Divider(),
          _FeatureRow(
            feature: 'Priority Support',
            free: false,
            premium: true,
          ),
        ],
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  final String feature;
  final bool free;
  final bool premium;
  final String? freeLimit;
  final String? premiumValue;

  const _FeatureRow({
    required this.feature,
    required this.free,
    required this.premium,
    this.freeLimit,
    this.premiumValue,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(feature),
          ),
          Expanded(
            child: Column(
              children: [
                if (freeLimit != null)
                  Text(
                    freeLimit!,
                    style: TextStyle(fontSize: 10, color: Colors.grey[600]),
                  ),
                Icon(
                  free ? Icons.check_circle : Icons.remove,
                  color: free ? AppTheme.primaryGreen : Colors.grey[300],
                  size: 20,
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: [
                if (premiumValue != null)
                  Text(
                    premiumValue!,
                    style: const TextStyle(
                      fontSize: 10,
                      color: AppTheme.primaryGreen,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                Icon(
                  premium ? Icons.check_circle : Icons.remove,
                  color: premium ? AppTheme.primaryGreen : Colors.grey[300],
                  size: 20,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  final String title;
  final String price;
  final String period;
  final String? savings;
  final String? monthlyEquivalent;
  final bool isSelected;
  final bool isBestValue;
  final VoidCallback onTap;

  const _PlanCard({
    required this.title,
    required this.price,
    required this.period,
    this.savings,
    this.monthlyEquivalent,
    required this.isSelected,
    this.isBestValue = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primaryGreen.withOpacity(0.1) : Colors.grey[50],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppTheme.primaryGreen : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Radio<bool>(
              value: true,
              groupValue: isSelected,
              onChanged: (_) => onTap(),
              activeColor: AppTheme.primaryGreen,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      if (isBestValue) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryYellow,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            'BEST VALUE',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  if (monthlyEquivalent != null)
                    Text(
                      monthlyEquivalent!,
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      price,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 24,
                      ),
                    ),
                    Text(
                      period,
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                  ],
                ),
                if (savings != null)
                  Text(
                    savings!,
                    style: const TextStyle(
                      color: AppTheme.primaryGreen,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TestimonialCard extends StatelessWidget {
  final String name;
  final String location;
  final String quote;

  const _TestimonialCard({
    required this.name,
    required this.location,
    required this.quote,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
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
              CircleAvatar(
                backgroundColor: AppTheme.primaryGreen.withOpacity(0.2),
                child: Text(
                  name[0],
                  style: const TextStyle(color: AppTheme.primaryGreen),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    location,
                    style: TextStyle(color: Colors.grey[600], fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Text(
              '"$quote"',
              style: TextStyle(
                color: Colors.grey[700],
                fontStyle: FontStyle.italic,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FAQItem extends StatefulWidget {
  final String question;
  final String answer;

  const _FAQItem({
    required this.question,
    required this.answer,
  });

  @override
  State<_FAQItem> createState() => _FAQItemState();
}

class _FAQItemState extends State<_FAQItem> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
      ),
      child: ExpansionTile(
        title: Text(
          widget.question,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        trailing: Icon(
          _isExpanded ? Icons.remove : Icons.add,
          color: AppTheme.primaryGreen,
        ),
        onExpansionChanged: (expanded) {
          setState(() => _isExpanded = expanded);
        },
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Text(
              widget.answer,
              style: TextStyle(color: Colors.grey[700], height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  final String selectedPlan;
  final VoidCallback onSubscribe;

  const _BottomBar({
    required this.selectedPlan,
    required this.onSubscribe,
  });

  String get _priceText {
    switch (selectedPlan) {
      case 'annual':
        return '\$49.99/year';
      case 'monthly':
        return '\$9.99/month';
      case 'lifetime':
        return '\$149.99 one-time';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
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
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.lock, size: 14, color: Colors.grey),
                const SizedBox(width: 4),
                Text(
                  'Secure payment • Cancel anytime',
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onSubscribe,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(
                  'Subscribe • $_priceText',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () {},
              child: const Text('Restore Purchases'),
            ),
          ],
        ),
      ),
    );
  }
}
