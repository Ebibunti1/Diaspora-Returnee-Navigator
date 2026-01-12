import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/models/mentor.dart';
import '../../../../core/models/user_profile.dart';

class BookSessionScreen extends ConsumerStatefulWidget {
  final String mentorId;

  const BookSessionScreen({super.key, required this.mentorId});

  @override
  ConsumerState<BookSessionScreen> createState() => _BookSessionScreenState();
}

class _BookSessionScreenState extends ConsumerState<BookSessionScreen> {
  int _currentStep = 0;
  DateTime? _selectedDate;
  String? _selectedTime;
  String _sessionType = 'video';
  String _sessionDuration = '30';
  final _notesController = TextEditingController();
  bool _isFreeTrial = false;

  final List<String> _availableTimes = [
    '09:00 AM',
    '10:00 AM',
    '11:00 AM',
    '02:00 PM',
    '03:00 PM',
    '04:00 PM',
    '05:00 PM',
    '06:00 PM',
  ];

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mentor = _getMockMentor(widget.mentorId);

    if (mentor == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Mentor not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Session'),
      ),
      body: Column(
        children: [
          // Mentor preview
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[50],
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: AppTheme.primaryGreen,
                  child: Text(
                    mentor.fullName.split(' ').map((n) => n[0]).join(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        mentor.fullName,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '${mentor.currentRole} • \$${mentor.hourlyRate.toInt()}/hr',
                        style: TextStyle(color: Colors.grey[600], fontSize: 13),
                      ),
                    ],
                  ),
                ),
                if (mentor.offersFreeSessions)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryGreen.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'Free trial',
                      style: TextStyle(
                        color: AppTheme.primaryGreen,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // Stepper
          Expanded(
            child: Stepper(
              currentStep: _currentStep,
              onStepContinue: () {
                if (_currentStep < 3) {
                  setState(() => _currentStep++);
                } else {
                  _confirmBooking(mentor);
                }
              },
              onStepCancel: () {
                if (_currentStep > 0) {
                  setState(() => _currentStep--);
                }
              },
              controlsBuilder: (context, details) {
                return Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Row(
                    children: [
                      ElevatedButton(
                        onPressed: details.onStepContinue,
                        child: Text(
                          _currentStep == 3 ? 'Confirm Booking' : 'Continue',
                        ),
                      ),
                      if (_currentStep > 0) ...[
                        const SizedBox(width: 12),
                        TextButton(
                          onPressed: details.onStepCancel,
                          child: const Text('Back'),
                        ),
                      ],
                    ],
                  ),
                );
              },
              steps: [
                // Step 1: Session Type
                Step(
                  title: const Text('Session Type'),
                  subtitle: Text(_getSessionTypeLabel()),
                  isActive: _currentStep >= 0,
                  state: _currentStep > 0 ? StepState.complete : StepState.indexed,
                  content: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (mentor.offersFreeSessions) ...[
                        _SessionOption(
                          icon: Icons.card_giftcard,
                          title: 'Free Intro Session',
                          subtitle: '15 min intro call (${mentor.freeSessionsPerMonth}/month available)',
                          isSelected: _isFreeTrial,
                          onTap: () => setState(() {
                            _isFreeTrial = true;
                            _sessionDuration = '15';
                          }),
                        ),
                        const SizedBox(height: 12),
                      ],
                      _SessionOption(
                        icon: Icons.videocam,
                        title: 'Video Call',
                        subtitle: 'Meet via Zoom or Google Meet',
                        isSelected: _sessionType == 'video' && !_isFreeTrial,
                        onTap: () => setState(() {
                          _sessionType = 'video';
                          _isFreeTrial = false;
                        }),
                      ),
                      const SizedBox(height: 12),
                      _SessionOption(
                        icon: Icons.phone,
                        title: 'Phone Call',
                        subtitle: 'Standard phone call',
                        isSelected: _sessionType == 'phone' && !_isFreeTrial,
                        onTap: () => setState(() {
                          _sessionType = 'phone';
                          _isFreeTrial = false;
                        }),
                      ),
                      const SizedBox(height: 12),
                      _SessionOption(
                        icon: Icons.message,
                        title: 'Chat Session',
                        subtitle: 'Text-based async conversation',
                        isSelected: _sessionType == 'chat' && !_isFreeTrial,
                        onTap: () => setState(() {
                          _sessionType = 'chat';
                          _isFreeTrial = false;
                        }),
                      ),
                    ],
                  ),
                ),

                // Step 2: Duration
                Step(
                  title: const Text('Duration'),
                  subtitle: Text('$_sessionDuration minutes'),
                  isActive: _currentStep >= 1,
                  state: _currentStep > 1 ? StepState.complete : StepState.indexed,
                  content: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (_isFreeTrial)
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryGreen.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.info, color: AppTheme.primaryGreen),
                              const SizedBox(width: 12),
                              const Expanded(
                                child: Text(
                                  'Free intro sessions are 15 minutes',
                                  style: TextStyle(color: AppTheme.primaryGreen),
                                ),
                              ),
                            ],
                          ),
                        )
                      else ...[
                        _DurationOption(
                          minutes: '30',
                          price: mentor.hourlyRate / 2,
                          isSelected: _sessionDuration == '30',
                          onTap: () => setState(() => _sessionDuration = '30'),
                        ),
                        const SizedBox(height: 12),
                        _DurationOption(
                          minutes: '60',
                          price: mentor.hourlyRate,
                          isSelected: _sessionDuration == '60',
                          onTap: () => setState(() => _sessionDuration = '60'),
                          isBestValue: true,
                        ),
                        const SizedBox(height: 12),
                        _DurationOption(
                          minutes: '90',
                          price: mentor.hourlyRate * 1.5,
                          discount: 10,
                          isSelected: _sessionDuration == '90',
                          onTap: () => setState(() => _sessionDuration = '90'),
                        ),
                      ],
                    ],
                  ),
                ),

                // Step 3: Date & Time
                Step(
                  title: const Text('Date & Time'),
                  subtitle: Text(_selectedDate != null && _selectedTime != null
                      ? '${_selectedDate!.day}/${_selectedDate!.month} at $_selectedTime'
                      : 'Select a slot'),
                  isActive: _currentStep >= 2,
                  state: _currentStep > 2 ? StepState.complete : StepState.indexed,
                  content: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Select Date', style: AppTextStyles.heading3),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 80,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: 14,
                          separatorBuilder: (_, __) => const SizedBox(width: 8),
                          itemBuilder: (context, index) {
                            final date = DateTime.now().add(Duration(days: index + 1));
                            final isSelected = _selectedDate?.day == date.day &&
                                _selectedDate?.month == date.month;
                            return _DateChip(
                              date: date,
                              isSelected: isSelected,
                              onTap: () => setState(() => _selectedDate = date),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text('Select Time (Ethiopia Time, GMT+3)', style: AppTextStyles.heading3),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _availableTimes.map((time) {
                          final isSelected = _selectedTime == time;
                          return InkWell(
                            onTap: () => setState(() => _selectedTime = time),
                            borderRadius: BorderRadius.circular(8),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppTheme.primaryGreen
                                    : Colors.grey[100],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                time,
                                style: TextStyle(
                                  color: isSelected ? Colors.white : Colors.grey[800],
                                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),

                // Step 4: Notes
                Step(
                  title: const Text('Session Notes'),
                  subtitle: const Text('Optional'),
                  isActive: _currentStep >= 3,
                  state: _currentStep > 3 ? StepState.complete : StepState.indexed,
                  content: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Share what you\'d like to discuss in this session:',
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _notesController,
                        maxLines: 4,
                        decoration: InputDecoration(
                          hintText: 'E.g., "I want to discuss how to navigate business '
                              'registration and find local partners in Addis Ababa..."',
                          filled: true,
                          fillColor: Colors.grey[50],
                        ),
                      ),
                      const SizedBox(height: 24),
                      _PricingSummary(
                        isFreeTrial: _isFreeTrial,
                        duration: _sessionDuration,
                        hourlyRate: mentor.hourlyRate,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getSessionTypeLabel() {
    if (_isFreeTrial) return 'Free intro (15 min)';
    switch (_sessionType) {
      case 'video':
        return 'Video call';
      case 'phone':
        return 'Phone call';
      case 'chat':
        return 'Chat session';
      default:
        return 'Select type';
    }
  }

  void _confirmBooking(Mentor mentor) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.check_circle, color: AppTheme.primaryGreen, size: 28),
            SizedBox(width: 12),
            Text('Booking Confirmed!'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Your session with ${mentor.fullName} has been booked.',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                      const SizedBox(width: 8),
                      Text(
                        '${_selectedDate?.day}/${_selectedDate?.month}/${_selectedDate?.year} at $_selectedTime',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.timer, size: 16, color: Colors.grey),
                      const SizedBox(width: 8),
                      Text('$_sessionDuration minutes'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'You\'ll receive a calendar invite and reminder before the session.',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              context.go('/mentors');
            },
            child: const Text('Done'),
          ),
        ],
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
        bio: 'Former Google engineer who returned to Ethiopia 5 years ago.',
        category: MentorCategory.technology,
        expertise: ['Software Engineering', 'Startups', 'Fintech'],
        originalCountry: OriginCountry.usa,
        originalCity: 'San Francisco',
        yearsInDiaspora: 15,
        yearsBackInEthiopia: 5,
        currentRole: 'CEO & Founder',
        currentCompany: 'EthioPay Technologies',
        languages: ['English', 'Amharic'],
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
        bio: 'Returned from Dubai 8 years ago to invest in manufacturing.',
        category: MentorCategory.manufacturing,
        expertise: ['Manufacturing', 'Import/Export', 'Business Registration'],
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

class _SessionOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool isSelected;
  final VoidCallback onTap;

  const _SessionOption({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isSelected,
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
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isSelected ? AppTheme.primaryGreen : Colors.grey[200],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: isSelected ? Colors.white : Colors.grey[600],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isSelected ? AppTheme.primaryGreen : Colors.black,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(color: Colors.grey[600], fontSize: 13),
                  ),
                ],
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_circle, color: AppTheme.primaryGreen),
          ],
        ),
      ),
    );
  }
}

class _DurationOption extends StatelessWidget {
  final String minutes;
  final double price;
  final int? discount;
  final bool isSelected;
  final bool isBestValue;
  final VoidCallback onTap;

  const _DurationOption({
    required this.minutes,
    required this.price,
    this.discount,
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
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        '$minutes minutes',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: isSelected ? AppTheme.primaryGreen : Colors.black,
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
                  if (discount != null)
                    Text(
                      '$discount% off hourly rate',
                      style: const TextStyle(
                        color: AppTheme.primaryGreen,
                        fontSize: 12,
                      ),
                    ),
                ],
              ),
            ),
            Text(
              '\$${price.toInt()}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            if (isSelected)
              const Padding(
                padding: EdgeInsets.only(left: 12),
                child: Icon(Icons.check_circle, color: AppTheme.primaryGreen),
              ),
          ],
        ),
      ),
    );
  }
}

class _DateChip extends StatelessWidget {
  final DateTime date;
  final bool isSelected;
  final VoidCallback onTap;

  const _DateChip({
    required this.date,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final dayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 60,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primaryGreen : Colors.grey[100],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              dayNames[date.weekday - 1],
              style: TextStyle(
                color: isSelected ? Colors.white70 : Colors.grey[600],
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${date.day}',
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PricingSummary extends StatelessWidget {
  final bool isFreeTrial;
  final String duration;
  final double hourlyRate;

  const _PricingSummary({
    required this.isFreeTrial,
    required this.duration,
    required this.hourlyRate,
  });

  @override
  Widget build(BuildContext context) {
    double price = 0;
    if (!isFreeTrial) {
      final minutes = int.parse(duration);
      price = hourlyRate * (minutes / 60);
      if (minutes == 90) {
        price = price * 0.9; // 10% discount
      }
    }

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
              const Text('Session Duration'),
              Text('$duration minutes'),
            ],
          ),
          const Divider(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Text(
                isFreeTrial ? 'FREE' : '\$${price.toInt()}',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: isFreeTrial ? AppTheme.primaryGreen : Colors.black,
                ),
              ),
            ],
          ),
          if (isFreeTrial)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(
                'This is a complimentary intro session',
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
              ),
            ),
        ],
      ),
    );
  }
}
