import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/theme/app_theme.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingPage> _pages = [
    OnboardingPage(
      title: 'Welcome Home',
      titleAmharic: 'እንኳን ደህና መጣህ',
      description: 'Your personal guide for returning to Ethiopia—confidently, legally, and culturally prepared.',
      icon: Icons.home_rounded,
      color: AppTheme.primaryGreen,
    ),
    OnboardingPage(
      title: 'Smart Document Navigator',
      titleAmharic: 'ብልጥ ሰነድ አሳሽ',
      description: 'Step-by-step checklists for visas, work permits, investment licenses, and more. Never miss a requirement.',
      icon: Icons.description_rounded,
      color: AppTheme.primaryYellow,
    ),
    OnboardingPage(
      title: 'Cultural Re-Onboarding',
      titleAmharic: 'የባህል እድሳት',
      description: 'Short videos on workplace norms, negotiation styles, and social etiquette. Avoid reverse culture shock.',
      icon: Icons.play_circle_rounded,
      color: AppTheme.primaryRed,
    ),
    OnboardingPage(
      title: 'Salary & Cost Converter',
      titleAmharic: 'ደሞዝ እና ወጪ ማነጻጸሪያ',
      description: 'Compare your salary\'s purchasing power. Know what life really costs in Addis before you move.',
      icon: Icons.attach_money_rounded,
      color: AppTheme.accentBlue,
    ),
    OnboardingPage(
      title: 'Mentor Matching',
      titleAmharic: 'አማካሪ ማገናኘት',
      description: 'Connect with successful returnees in your field. Get real advice from those who\'ve done it.',
      icon: Icons.people_rounded,
      color: AppTheme.primaryGreen,
    ),
  ];

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      context.go('/login');
    }
  }

  void _skipToLogin() {
    context.go('/login');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Skip button
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: _skipToLogin,
                child: const Text('Skip'),
              ),
            ),
            
            // Page content
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  final page = _pages[index];
                  return Padding(
                    padding: const EdgeInsets.all(32.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Icon
                        Container(
                          width: 140, // Slightly larger
                          height: 140,
                          decoration: BoxDecoration(
                            color: page.color.withOpacity(0.1),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: page.color.withOpacity(0.2),
                                blurRadius: 20,
                                spreadRadius: 5,
                              )
                            ]
                          ),
                          child: Icon(
                            page.icon,
                            size: 70,
                            color: page.color,
                          ),
                        ).animate().scale(duration: 600.ms, curve: Curves.easeOutBack),
                        const SizedBox(height: 56),
                        
                        // Title
                        Text(
                          page.title,
                          style: AppTextStyles.heading1.copyWith(
                            color: page.color,
                          ),
                          textAlign: TextAlign.center,
                        ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.3, end: 0),
                        const SizedBox(height: 12),
                        
                        // Amharic title
                        Text(
                          page.titleAmharic,
                          style: AppTextStyles.heading3.copyWith(
                            color: AppTheme.textSecondaryLight,
                          ),
                          textAlign: TextAlign.center,
                        ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.3, end: 0),
                        const SizedBox(height: 24),
                        
                        // Description
                        Text(
                          page.description,
                          style: AppTextStyles.body.copyWith(
                            color: AppTheme.textSecondaryLight,
                            height: 1.6,
                            fontSize: 18, // Improved readability
                          ),
                          textAlign: TextAlign.center,
                        ).animate().fadeIn(delay: 400.ms),
                      ],
                    ),
                  );
                },
              ),
            ),
            
            // Page indicators
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _pages.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: _currentPage == index ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? _pages[_currentPage].color
                        : Colors.grey[300],
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
            
            // Next/Get Started button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _nextPage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _pages[_currentPage].color,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: Text(
                    _currentPage == _pages.length - 1 ? 'Get Started' : 'Next',
                    style: const TextStyle(fontSize: 18),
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

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}

class OnboardingPage {
  final String title;
  final String titleAmharic;
  final String description;
  final IconData icon;
  final Color color;

  OnboardingPage({
    required this.title,
    required this.titleAmharic,
    required this.description,
    required this.icon,
    required this.color,
  });
}
