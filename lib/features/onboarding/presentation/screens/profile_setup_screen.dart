import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/models/user_profile.dart';

class ProfileSetupScreen extends ConsumerStatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  ConsumerState<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends ConsumerState<ProfileSetupScreen> {
  final PageController _pageController = PageController();
  int _currentStep = 0;
  final int _totalSteps = 4;

  // Form data
  OriginCountry? _selectedCountry;
  String _originCity = '';
  ReturnPurpose? _selectedPurpose;
  IndustrySector? _selectedSector;
  int _plannedStayMonths = 12;
  bool _hasEthiopianOriginId = false;
  bool _hasForeignPassport = true;
  DateTime? _plannedReturnDate;

  void _nextStep() {
    if (_currentStep < _totalSteps - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      setState(() => _currentStep++);
    } else {
      _completeSetup();
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      setState(() => _currentStep--);
    }
  }

  void _completeSetup() {
    // Save profile and navigate to home
    context.go('/');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: _currentStep > 0
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: _previousStep,
              )
            : null,
        title: Text('Step ${_currentStep + 1} of $_totalSteps'),
        actions: [
          if (_currentStep < _totalSteps - 1)
            TextButton(
              onPressed: _nextStep,
              child: const Text('Skip'),
            ),
        ],
      ),
      body: Column(
        children: [
          // Progress indicator
          LinearProgressIndicator(
            value: (_currentStep + 1) / _totalSteps,
            backgroundColor: Colors.grey[200],
            valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primaryGreen),
          ),
          
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildCountryStep(),
                _buildPurposeStep(),
                _buildSectorStep(),
                _buildDetailsStep(),
              ],
            ),
          ),
          
          // Continue button
          Padding(
            padding: const EdgeInsets.all(24),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _canProceed() ? _nextStep : null,
                child: Text(
                  _currentStep == _totalSteps - 1 ? 'Complete Setup' : 'Continue',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  bool _canProceed() {
    switch (_currentStep) {
      case 0:
        return _selectedCountry != null;
      case 1:
        return _selectedPurpose != null;
      case 2:
        return _selectedSector != null;
      case 3:
        return true;
      default:
        return false;
    }
  }

  Widget _buildCountryStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Where are you returning from?',
            style: AppTextStyles.heading2,
          ),
          const SizedBox(height: 8),
          Text(
            'This helps us customize your document requirements',
            style: AppTextStyles.body.copyWith(color: AppTheme.textSecondaryLight),
          ),
          const SizedBox(height: 32),
          
          ...OriginCountry.values.map((country) {
            final displayName = _getCountryDisplayName(country);
            final flag = _getCountryFlag(country);
            
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _SelectionCard(
                title: displayName,
                leading: Text(flag, style: const TextStyle(fontSize: 24)),
                isSelected: _selectedCountry == country,
                onTap: () => setState(() => _selectedCountry = country),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildPurposeStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Why are you returning?',
            style: AppTextStyles.heading2,
          ),
          const SizedBox(height: 8),
          Text(
            'This determines your legal pathway and requirements',
            style: AppTextStyles.body.copyWith(color: AppTheme.textSecondaryLight),
          ),
          const SizedBox(height: 32),
          
          ...ReturnPurpose.values.map((purpose) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _SelectionCard(
                title: _getPurposeDisplayName(purpose),
                subtitle: _getPurposeDescription(purpose),
                icon: _getPurposeIcon(purpose),
                isSelected: _selectedPurpose == purpose,
                onTap: () => setState(() => _selectedPurpose = purpose),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildSectorStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'What\'s your industry?',
            style: AppTextStyles.heading2,
          ),
          const SizedBox(height: 8),
          Text(
            'We\'ll connect you with relevant mentors and resources',
            style: AppTextStyles.body.copyWith(color: AppTheme.textSecondaryLight),
          ),
          const SizedBox(height: 32),
          
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: IndustrySector.values.map((sector) {
              return ChoiceChip(
                label: Text(_getSectorDisplayName(sector)),
                selected: _selectedSector == sector,
                onSelected: (selected) {
                  if (selected) setState(() => _selectedSector = sector);
                },
                selectedColor: AppTheme.primaryGreen.withOpacity(0.2),
                labelStyle: TextStyle(
                  color: _selectedSector == sector
                      ? AppTheme.primaryGreen
                      : AppTheme.textPrimaryLight,
                  fontWeight: _selectedSector == sector
                      ? FontWeight.bold
                      : FontWeight.normal,
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailsStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'A few more details',
            style: AppTextStyles.heading2,
          ),
          const SizedBox(height: 8),
          Text(
            'This helps us personalize your experience',
            style: AppTextStyles.body.copyWith(color: AppTheme.textSecondaryLight),
          ),
          const SizedBox(height: 32),
          
          // Ethiopian Origin ID
          SwitchListTile(
            title: const Text('Do you have an Ethiopian Origin ID (Yellow Card)?'),
            subtitle: const Text('This affects some document requirements'),
            value: _hasEthiopianOriginId,
            onChanged: (value) => setState(() => _hasEthiopianOriginId = value),
            activeColor: AppTheme.primaryGreen,
          ),
          const Divider(),
          
          // Planned stay
          ListTile(
            title: const Text('How long do you plan to stay?'),
            subtitle: Text(_getStayDurationLabel()),
            trailing: const Icon(Icons.chevron_right),
            onTap: _showStayDurationPicker,
          ),
          const Divider(),
          
          // Planned return date
          ListTile(
            title: const Text('When do you plan to return?'),
            subtitle: Text(
              _plannedReturnDate != null
                  ? '${_plannedReturnDate!.month}/${_plannedReturnDate!.year}'
                  : 'Not set',
            ),
            trailing: const Icon(Icons.calendar_today),
            onTap: _showReturnDatePicker,
          ),
        ],
      ),
    );
  }

  String _getStayDurationLabel() {
    if (_plannedStayMonths == 0) return 'Permanent';
    if (_plannedStayMonths < 12) return '$_plannedStayMonths months';
    final years = _plannedStayMonths ~/ 12;
    final months = _plannedStayMonths % 12;
    if (months == 0) return '$years year${years > 1 ? 's' : ''}';
    return '$years year${years > 1 ? 's' : ''} $months months';
  }

  void _showStayDurationPicker() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Select duration', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ...[6, 12, 24, 36, 60, 0].map((months) {
              String label;
              if (months == 0) {
                label = 'Permanent';
              } else if (months < 12) {
                label = '$months months';
              } else {
                label = '${months ~/ 12} year${months >= 24 ? 's' : ''}';
              }
              return ListTile(
                title: Text(label),
                trailing: _plannedStayMonths == months
                    ? const Icon(Icons.check, color: AppTheme.primaryGreen)
                    : null,
                onTap: () {
                  setState(() => _plannedStayMonths = months);
                  Navigator.pop(context);
                },
              );
            }),
          ],
        ),
      ),
    );
  }

  void _showReturnDatePicker() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _plannedReturnDate ?? DateTime.now().add(const Duration(days: 90)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
    );
    if (date != null) {
      setState(() => _plannedReturnDate = date);
    }
  }

  String _getCountryDisplayName(OriginCountry country) {
    switch (country) {
      case OriginCountry.usa: return 'United States';
      case OriginCountry.uk: return 'United Kingdom';
      case OriginCountry.canada: return 'Canada';
      case OriginCountry.germany: return 'Germany';
      case OriginCountry.uae: return 'United Arab Emirates';
      case OriginCountry.saudiArabia: return 'Saudi Arabia';
      case OriginCountry.sweden: return 'Sweden';
      case OriginCountry.norway: return 'Norway';
      case OriginCountry.australia: return 'Australia';
      case OriginCountry.southAfrica: return 'South Africa';
      case OriginCountry.other: return 'Other';
    }
  }

  String _getCountryFlag(OriginCountry country) {
    switch (country) {
      case OriginCountry.usa: return '🇺🇸';
      case OriginCountry.uk: return '🇬🇧';
      case OriginCountry.canada: return '🇨🇦';
      case OriginCountry.germany: return '🇩🇪';
      case OriginCountry.uae: return '🇦🇪';
      case OriginCountry.saudiArabia: return '🇸🇦';
      case OriginCountry.sweden: return '🇸🇪';
      case OriginCountry.norway: return '🇳🇴';
      case OriginCountry.australia: return '🇦🇺';
      case OriginCountry.southAfrica: return '🇿🇦';
      case OriginCountry.other: return '🌍';
    }
  }

  String _getPurposeDisplayName(ReturnPurpose purpose) {
    switch (purpose) {
      case ReturnPurpose.employment: return 'Employment';
      case ReturnPurpose.investment: return 'Investment';
      case ReturnPurpose.ngo: return 'NGO / Non-Profit';
      case ReturnPurpose.startup: return 'Start a Business';
      case ReturnPurpose.entrepreneurship: return 'Entrepreneurship';
      case ReturnPurpose.family: return 'Family Reasons';
      case ReturnPurpose.retirement: return 'Retirement';
      case ReturnPurpose.other: return 'Other';
    }
  }

  String _getPurposeDescription(ReturnPurpose purpose) {
    switch (purpose) {
      case ReturnPurpose.employment: return 'Working for a company in Ethiopia';
      case ReturnPurpose.investment: return 'Investing capital in Ethiopian businesses';
      case ReturnPurpose.ngo: return 'Working with NGOs or development organizations';
      case ReturnPurpose.startup: return 'Starting your own business';
      case ReturnPurpose.entrepreneurship: return 'Building entrepreneurial ventures';
      case ReturnPurpose.family: return 'Returning for family-related reasons';
      case ReturnPurpose.retirement: return 'Retiring in Ethiopia';
      case ReturnPurpose.other: return 'Other reasons for returning';
    }
  }

  IconData _getPurposeIcon(ReturnPurpose purpose) {
    switch (purpose) {
      case ReturnPurpose.employment: return Icons.work;
      case ReturnPurpose.investment: return Icons.trending_up;
      case ReturnPurpose.ngo: return Icons.volunteer_activism;
      case ReturnPurpose.startup: return Icons.rocket_launch;
      case ReturnPurpose.entrepreneurship: return Icons.lightbulb;
      case ReturnPurpose.family: return Icons.family_restroom;
      case ReturnPurpose.retirement: return Icons.beach_access;
      case ReturnPurpose.other: return Icons.more_horiz;
    }
  }

  String _getSectorDisplayName(IndustrySector sector) {
    switch (sector) {
      case IndustrySector.technology: return 'Technology';
      case IndustrySector.manufacturing: return 'Manufacturing';
      case IndustrySector.healthcare: return 'Healthcare';
      case IndustrySector.agriculture: return 'Agriculture';
      case IndustrySector.finance: return 'Finance';
      case IndustrySector.education: return 'Education';
      case IndustrySector.hospitality: return 'Hospitality';
      case IndustrySector.realEstate: return 'Real Estate';
      case IndustrySector.ngo: return 'NGO';
      case IndustrySector.consulting: return 'Consulting';
      case IndustrySector.retail: return 'Retail';
      case IndustrySector.other: return 'Other';
    }
  }
}

class _SelectionCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? leading;
  final IconData? icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _SelectionCard({
    required this.title,
    this.subtitle,
    this.leading,
    this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? AppTheme.primaryGreen.withOpacity(0.1) : Colors.white,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? AppTheme.primaryGreen : Colors.grey[300]!,
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              if (leading != null) ...[
                leading!,
                const SizedBox(width: 16),
              ] else if (icon != null) ...[
                Icon(
                  icon,
                  color: isSelected ? AppTheme.primaryGreen : Colors.grey[600],
                ),
                const SizedBox(width: 16),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                        color: isSelected ? AppTheme.primaryGreen : AppTheme.textPrimaryLight,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        subtitle!,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (isSelected)
                const Icon(Icons.check_circle, color: AppTheme.primaryGreen),
            ],
          ),
        ),
      ),
    );
  }
}
