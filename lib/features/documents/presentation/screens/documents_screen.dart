import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/models/document_requirement.dart';
import '../../data/document_repository.dart';

class DocumentsScreen extends ConsumerStatefulWidget {
  const DocumentsScreen({super.key});

  @override
  ConsumerState<DocumentsScreen> createState() => _DocumentsScreenState();
}

class _DocumentsScreenState extends ConsumerState<DocumentsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late DocumentRepository _repository;
  DocumentCategory? _selectedCategory;
  List<String> _completedDocIds = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }
  
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Initialize repository and load state
    _repository = ref.read(documentRepositoryProvider);
    _repository.init().then((_) {
      _loadCompletedDocs();
    });
  }
  
  void _loadCompletedDocs() {
    if (mounted) {
      setState(() {
        _completedDocIds = _repository.getCompletedDocumentIds();
      });
    }
  }
  
  Future<void> _toggleDocument(String docId) async {
    await _repository.toggleDocumentCompletion(docId);
    _loadCompletedDocs();
  }

  final List<DocumentRequirement> _documents = [
    DocumentRequirement(
      id: 'ethiopian-origin-id',
      title: 'Ethiopian Origin ID (Yellow Card)',
      titleAmharic: 'የኢትዮጵያ ዜግነት መታወቂያ',
      description: 'Essential for diaspora Ethiopians. Grants rights similar to citizens for banking, property ownership, and investment.',
      category: DocumentCategory.immigration,
      priority: DocumentPriority.critical,
      stepOrder: 1,
      requiredDocuments: [
        'Valid foreign passport',
        'Birth certificate (or proof of Ethiopian origin)',
        'Two passport-size photos',
        'Application form',
        'Processing fee (\$50-100)',
      ],
      commonRejectionReasons: [
        'Incomplete birth certificate documentation',
        'Photos not meeting specifications',
        'Missing proof of Ethiopian lineage',
      ],
      ministryName: 'Immigration, Nationality and Vital Events Agency',
      ministryAddress: 'Addis Ababa, Ethiopia',
      estimatedProcessingTime: '1-3 months',
      estimatedCost: '\$50-100',
      tips: [
        'Apply at Ethiopian embassy abroad before arriving',
        'Bring original documents, not copies',
        'Processing is faster in Addis than abroad',
      ],
      requiresPhysicalPresence: false,
      lastUpdated: DateTime(2025, 1, 1),
    ),
    DocumentRequirement(
      id: 'investment-license',
      title: 'Investment License',
      titleAmharic: 'የኢንቨስትመንት ፈቃድ',
      description: 'Required for foreign nationals and diaspora wanting to invest in Ethiopia. Different sectors have different requirements.',
      category: DocumentCategory.investment,
      priority: DocumentPriority.critical,
      stepOrder: 2,
      requiredDocuments: [
        'Ethiopian Origin ID or valid passport',
        'Business plan',
        'Proof of capital (bank statement)',
        'Investment application form',
        'Company registration documents (if existing company)',
      ],
      commonRejectionReasons: [
        'Insufficient capital for chosen sector',
        'Incomplete business plan',
        'Sector not open to foreign investment',
      ],
      ministryName: 'Ethiopian Investment Commission',
      officialWebsite: 'https://www.investethiopia.gov.et',
      estimatedProcessingTime: '2-4 weeks',
      estimatedCost: 'Varies by sector',
      tips: [
        'Check sector-specific minimum capital requirements',
        'Manufacturing and export sectors have incentives',
        'Consider industrial park locations for benefits',
      ],
      prerequisiteDocumentIds: ['ethiopian-origin-id'],
      requiresPhysicalPresence: true,
      lastUpdated: DateTime(2025, 1, 1),
    ),
    DocumentRequirement(
      id: 'work-permit',
      title: 'Foreign Nationals Work Permit',
      titleAmharic: 'የውጭ ዜጎች የስራ ፈቃድ',
      description: 'Required for employment in Ethiopia. Employer typically sponsors this application.',
      category: DocumentCategory.employment,
      priority: DocumentPriority.critical,
      stepOrder: 2,
      requiredDocuments: [
        'Valid passport',
        'Employment contract',
        'Educational certificates (authenticated)',
        'CV/Resume',
        'Medical certificate',
        'Passport photos',
        'Employer sponsorship letter',
      ],
      commonRejectionReasons: [
        'Position could be filled by local worker',
        'Unauthenticated educational documents',
        'Incomplete employer documentation',
      ],
      ministryName: 'Ministry of Labour and Skills',
      estimatedProcessingTime: '2-4 weeks',
      estimatedCost: '\$200-500',
      tips: [
        'Have your employer start the process early',
        'Authenticate all educational documents in home country',
        'Renewals are easier than initial applications',
      ],
      requiresPhysicalPresence: true,
      lastUpdated: DateTime(2025, 1, 1),
    ),
    DocumentRequirement(
      id: 'bank-account',
      title: 'Bank Account Opening',
      titleAmharic: 'የባንክ ሒሳብ መክፈት',
      description: 'Essential for receiving salary, investing, and daily transactions in Ethiopia.',
      category: DocumentCategory.banking,
      priority: DocumentPriority.high,
      stepOrder: 3,
      requiredDocuments: [
        'Ethiopian Origin ID or Work Permit',
        'Valid passport',
        'Proof of address in Ethiopia',
        'Passport photos',
        'Initial deposit',
      ],
      commonRejectionReasons: [
        'Missing Ethiopian Origin ID',
        'No proof of local address',
      ],
      ministryName: 'Various Banks (CBE, Awash, Dashen)',
      estimatedProcessingTime: '1-3 days',
      estimatedCost: 'Minimal (deposit only)',
      tips: [
        'Commercial Bank of Ethiopia is largest but slower',
        'Private banks like Awash have better service',
        'Mobile banking available at most banks',
      ],
      prerequisiteDocumentIds: ['ethiopian-origin-id'],
      requiresPhysicalPresence: true,
      lastUpdated: DateTime(2025, 1, 1),
    ),
    DocumentRequirement(
      id: 'tax-registration',
      title: 'Tax Identification Number (TIN)',
      titleAmharic: 'የግብር ከፋይ መለያ ቁጥር',
      description: 'Required for business operations, employment, and property transactions.',
      category: DocumentCategory.tax,
      priority: DocumentPriority.high,
      stepOrder: 4,
      requiredDocuments: [
        'Ethiopian Origin ID or Work Permit',
        'Valid passport',
        'Business license (if applicable)',
        'Proof of address',
      ],
      commonRejectionReasons: [
        'Incomplete address information',
        'Missing business registration',
      ],
      ministryName: 'Ethiopian Revenues and Customs Authority',
      estimatedProcessingTime: '1-2 weeks',
      estimatedCost: 'Free',
      tips: [
        'Required before you can be legally employed',
        'Needed for any property purchase',
        'Can be done online in some cases',
      ],
      prerequisiteDocumentIds: ['ethiopian-origin-id'],
      requiresPhysicalPresence: true,
      lastUpdated: DateTime(2025, 1, 1),
    ),
    DocumentRequirement(
      id: 'residence-permit',
      title: 'Residence Permit',
      titleAmharic: 'የመኖሪያ ፈቃድ',
      description: 'Required for long-term stay. Different types based on purpose of stay.',
      category: DocumentCategory.immigration,
      priority: DocumentPriority.high,
      stepOrder: 3,
      requiredDocuments: [
        'Valid passport with visa',
        'Work permit or Investment license',
        'Proof of accommodation',
        'Medical certificate',
        'Police clearance from home country',
        'Passport photos',
      ],
      commonRejectionReasons: [
        'Expired visa during application',
        'Missing police clearance',
        'Incomplete medical examination',
      ],
      ministryName: 'Immigration, Nationality and Vital Events Agency',
      estimatedProcessingTime: '2-4 weeks',
      estimatedCost: '\$100-200 annually',
      tips: [
        'Apply before tourist visa expires',
        'Keep all documents with you during processing',
        'Renewal is simpler than initial application',
      ],
      prerequisiteDocumentIds: ['work-permit'],
      requiresPhysicalPresence: true,
      lastUpdated: DateTime(2025, 1, 1),
    ),
  ];

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<DocumentRequirement> get _filteredDocuments {
    if (_selectedCategory == null) return _documents;
    return _documents.where((d) => d.category == _selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Document Navigator'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Checklist'),
            Tab(text: 'By Category'),
            Tab(text: 'Timeline'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildChecklistTab(),
          _buildCategoryTab(),
          _buildTimelineTab(),
        ],
      ),
    );
  }

  Widget _buildChecklistTab() {
    final sortedDocs = List<DocumentRequirement>.from(_documents)
      ..sort((a, b) => a.stepOrder.compareTo(b.stepOrder));

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: sortedDocs.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return _buildProgressHeader();
        }
        
        final doc = sortedDocs[index - 1];
        final isCompleted = _completedDocIds.contains(doc.id);
        
        return _DocumentChecklistItem(
          document: doc,
          isCompleted: isCompleted,
          stepNumber: index,
          onTap: () => context.go('/documents/${doc.id}'),
          onCheckboxChanged: (value) => _toggleDocument(doc.id),
        );
      },
    );
  }

  Widget _buildProgressHeader() {
    final completedCount = _completedDocIds.where((id) => _documents.any((d) => d.id == id)).length;
    final totalCount = _documents.length;
    final percent = totalCount == 0 ? 0.0 : completedCount / totalCount;

    return Card(
      margin: const EdgeInsets.only(bottom: 24),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Your Progress', style: AppTextStyles.heading3),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryGreen.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '$completedCount of $totalCount completed',
                    style: TextStyle(
                      color: AppTheme.primaryGreen,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: 2 / 6,
                minHeight: 12,
                backgroundColor: Colors.grey[200],
                valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primaryGreen),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.primaryYellow.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppTheme.primaryYellow.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.lightbulb, color: AppTheme.primaryYellow),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Tip: Complete steps in order. Some documents require others as prerequisites.',
                      style: TextStyle(color: Colors.grey[700], fontSize: 13),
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

  Widget _buildCategoryTab() {
    final categories = DocumentCategory.values;
    
    return Column(
      children: [
        // Category filter chips
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              FilterChip(
                label: const Text('All'),
                selected: _selectedCategory == null,
                onSelected: (selected) {
                  setState(() => _selectedCategory = null);
                },
              ),
              const SizedBox(width: 8),
              ...categories.map((category) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(_getCategoryName(category)),
                    selected: _selectedCategory == category,
                    onSelected: (selected) {
                      setState(() => _selectedCategory = selected ? category : null);
                    },
                  ),
                );
              }),
            ],
          ),
        ),
        
        // Document list
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _filteredDocuments.length,
            itemBuilder: (context, index) {
              final doc = _filteredDocuments[index];
              return _DocumentCard(
                document: doc,
                onTap: () => context.go('/documents/${doc.id}'),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTimelineTab() {
    final sortedDocs = List<DocumentRequirement>.from(_documents)
      ..sort((a, b) => a.stepOrder.compareTo(b.stepOrder));

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: sortedDocs.length,
      itemBuilder: (context, index) {
        final doc = sortedDocs[index];
        final isCompleted = index < 2;
        final isCurrent = index == 2;
        
        return _TimelineItem(
          document: doc,
          isFirst: index == 0,
          isLast: index == sortedDocs.length - 1,
          isCompleted: isCompleted,
          isCurrent: isCurrent,
          onTap: () => context.go('/documents/${doc.id}'),
        );
      },
    );
  }

  String _getCategoryName(DocumentCategory category) {
    switch (category) {
      case DocumentCategory.immigration:
        return 'Immigration';
      case DocumentCategory.investment:
        return 'Investment';
      case DocumentCategory.employment:
        return 'Employment';
      case DocumentCategory.banking:
        return 'Banking';
      case DocumentCategory.tax:
        return 'Tax';
      case DocumentCategory.housing:
        return 'Housing';
      case DocumentCategory.business:
        return 'Business';
      case DocumentCategory.education:
        return 'Education';
      case DocumentCategory.healthcare:
        return 'Healthcare';
    }
  }
}

class _DocumentChecklistItem extends StatelessWidget {
  final DocumentRequirement document;
  final bool isCompleted;
  final int stepNumber;
  final VoidCallback onTap;
  final ValueChanged<bool?>? onCheckboxChanged;

  const _DocumentChecklistItem({
    required this.document,
    required this.isCompleted,
    required this.stepNumber,
    required this.onTap,
    this.onCheckboxChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Checkbox instead of step indicator for interactivity
              SizedBox(
                height: 24,
                width: 24,
                child: Checkbox(
                  value: isCompleted,
                  onChanged: onCheckboxChanged,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                ),
              ),
              const SizedBox(width: 16),
              
              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      document.title,
                      style: AppTextStyles.body.copyWith(
                        fontWeight: FontWeight.w600,
                        decoration: isCompleted ? TextDecoration.lineThrough : null,
                        color: isCompleted ? Colors.grey : null,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      document.titleAmharic,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                        decoration: isCompleted ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _InfoChip(
                          icon: Icons.access_time,
                          label: document.estimatedProcessingTime ?? 'Varies',
                        ),
                        const SizedBox(width: 8),
                        _PriorityBadge(priority: document.priority),
                      ],
                    ),
                  ],
                ),
              ),
              
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }

  Color _getPriorityColor(DocumentPriority priority) {
    switch (priority) {
      case DocumentPriority.critical:
        return AppTheme.primaryRed;
      case DocumentPriority.high:
        return AppTheme.primaryYellow;
      case DocumentPriority.medium:
        return AppTheme.accentBlue;
      case DocumentPriority.optional:
        return Colors.grey;
    }
  }
}

class _DocumentCard extends StatelessWidget {
  final DocumentRequirement document;
  final VoidCallback onTap;

  const _DocumentCard({
    required this.document,
    required this.onTap,
  });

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
                children: [
                  Expanded(
                    child: Text(
                      document.title,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ),
                  _PriorityBadge(priority: document.priority),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                document.description,
                style: TextStyle(color: Colors.grey[600], fontSize: 14),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _InfoChip(
                    icon: Icons.business,
                    label: document.ministryName ?? 'Various',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final DocumentRequirement document;
  final bool isFirst;
  final bool isLast;
  final bool isCompleted;
  final bool isCurrent;
  final VoidCallback onTap;

  const _TimelineItem({
    required this.document,
    required this.isFirst,
    required this.isLast,
    required this.isCompleted,
    required this.isCurrent,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Timeline indicator
            SizedBox(
              width: 60,
              child: Column(
                children: [
                  if (!isFirst)
                    Container(
                      width: 2,
                      height: 20,
                      color: isCompleted ? AppTheme.primaryGreen : Colors.grey[300],
                    ),
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: isCompleted
                          ? AppTheme.primaryGreen
                          : isCurrent
                              ? AppTheme.primaryYellow
                              : Colors.grey[300],
                      shape: BoxShape.circle,
                      border: isCurrent
                          ? Border.all(color: AppTheme.primaryYellow, width: 3)
                          : null,
                    ),
                    child: isCompleted
                        ? const Icon(Icons.check, color: Colors.white, size: 14)
                        : null,
                  ),
                  if (!isLast)
                    Expanded(
                      child: Container(
                        width: 2,
                        color: isCompleted ? AppTheme.primaryGreen : Colors.grey[300],
                      ),
                    ),
                ],
              ),
            ),
            
            // Content
            Expanded(
              child: Card(
                margin: const EdgeInsets.only(bottom: 16),
                color: isCurrent ? AppTheme.primaryYellow.withOpacity(0.1) : null,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (isCurrent)
                        Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryYellow,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            'CURRENT STEP',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      Text(
                        document.title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          decoration: isCompleted ? TextDecoration.lineThrough : null,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        document.ministryName ?? '',
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(Icons.access_time, size: 14, color: Colors.grey[600]),
                          const SizedBox(width: 4),
                          Text(
                            document.estimatedProcessingTime ?? 'Varies',
                            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: Colors.grey[600]),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(fontSize: 11, color: Colors.grey[600]),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _PriorityBadge extends StatelessWidget {
  final DocumentPriority priority;

  const _PriorityBadge({required this.priority});

  @override
  Widget build(BuildContext context) {
    Color color;
    String label;
    
    switch (priority) {
      case DocumentPriority.critical:
        color = AppTheme.primaryRed;
        label = 'Critical';
        break;
      case DocumentPriority.high:
        color = AppTheme.primaryYellow;
        label = 'High';
        break;
      case DocumentPriority.medium:
        color = AppTheme.accentBlue;
        label = 'Medium';
        break;
      case DocumentPriority.optional:
        color = Colors.grey;
        label = 'Optional';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
