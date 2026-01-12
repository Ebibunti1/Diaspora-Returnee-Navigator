import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/models/document_requirement.dart';

class DocumentDetailScreen extends ConsumerStatefulWidget {
  final String documentId;

  const DocumentDetailScreen({super.key, required this.documentId});

  @override
  ConsumerState<DocumentDetailScreen> createState() => _DocumentDetailScreenState();
}

class _DocumentDetailScreenState extends ConsumerState<DocumentDetailScreen> {
  bool _isCompleted = false;
  final Set<int> _completedRequirements = {};

  // Mock data - in production, fetch from provider
  DocumentRequirement get _document => DocumentRequirement(
    id: widget.documentId,
    title: 'Ethiopian Origin ID (Yellow Card)',
    titleAmharic: 'የኢትዮጵያ ዜግነት መታወቂያ',
    description: 'The Ethiopian Origin ID, commonly known as the "Yellow Card," is essential for diaspora Ethiopians. It grants rights similar to citizens including the ability to open bank accounts, own property, invest without restrictions, and work without a work permit.',
    descriptionAmharic: 'የኢትዮጵያ ዜግነት መታወቂያ ለዲያስፖራ ኢትዮጵያውያን አስፈላጊ ነው። የባንክ ሂሳብ መክፈት፣ ንብረት መያዝ፣ ያለ ገደብ ኢንቨስት ማድረግ እና ያለ የስራ ፈቃድ መስራት ይችላሉ።',
    category: DocumentCategory.immigration,
    priority: DocumentPriority.critical,
    stepOrder: 1,
    requiredDocuments: [
      'Valid foreign passport (original + copy)',
      'Birth certificate proving Ethiopian origin',
      'Two recent passport-size photographs (white background)',
      'Completed application form',
      'Processing fee payment receipt (\$50-100)',
      'Parent\'s ID or passport if proving origin through parents',
    ],
    commonRejectionReasons: [
      'Birth certificate not authenticated or translated',
      'Photos do not meet specifications (size, background)',
      'Missing proof of Ethiopian lineage for second-generation',
      'Incomplete or incorrectly filled application form',
      'Passport validity less than 6 months',
    ],
    tips: [
      'Apply at the Ethiopian embassy in your country before arriving—it\'s often faster',
      'Bring ORIGINAL documents, not just copies',
      'If applying in Addis, go early (before 9 AM) to avoid long queues',
      'Processing in Addis is typically faster than at embassies abroad',
      'Keep a photocopy of all documents you submit',
      'The Yellow Card is valid for life but needs renewal every 5 years',
    ],
    ministryName: 'Immigration, Nationality and Vital Events Agency',
    ministryAddress: 'Churchill Avenue, Addis Ababa, Ethiopia',
    officialWebsite: 'https://www.mfa.gov.et',
    estimatedProcessingTime: '1-3 months (abroad) / 2-4 weeks (Addis)',
    estimatedCost: '\$50-100 (varies by embassy)',
    requiresPhysicalPresence: false,
    lastUpdated: DateTime(2025, 1, 1),
  );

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
                    colors: [
                      AppTheme.primaryGreen,
                      AppTheme.primaryGreen.withOpacity(0.8),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            _document.categoryDisplayName,
                            style: const TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          _document.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _document.titleAmharic,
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
          ),
          
          // Content
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Quick info cards
                Row(
                  children: [
                    Expanded(
                      child: _InfoCard(
                        icon: Icons.access_time,
                        label: 'Processing Time',
                        value: _document.estimatedProcessingTime ?? 'Varies',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _InfoCard(
                        icon: Icons.attach_money,
                        label: 'Cost',
                        value: _document.estimatedCost ?? 'Varies',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _InfoCard(
                        icon: Icons.location_on,
                        label: 'Physical Presence',
                        value: _document.requiresPhysicalPresence ? 'Required' : 'Not Required',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _InfoCard(
                        icon: Icons.priority_high,
                        label: 'Priority',
                        value: _document.priorityLabel,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                
                // Description
                Text('About This Document', style: AppTextStyles.heading3),
                const SizedBox(height: 12),
                Text(
                  _document.description,
                  style: TextStyle(color: Colors.grey[700], height: 1.6),
                ),
                const SizedBox(height: 8),
                ExpansionTile(
                  title: const Text('View in Amharic'),
                  tilePadding: EdgeInsets.zero,
                  children: [
                    Text(
                      _document.descriptionAmharic ?? '',
                      style: TextStyle(color: Colors.grey[700], height: 1.6),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                
                // Required documents checklist
                Text('Required Documents', style: AppTextStyles.heading3),
                const SizedBox(height: 4),
                Text(
                  'Check off items as you gather them',
                  style: TextStyle(color: Colors.grey[600], fontSize: 14),
                ),
                const SizedBox(height: 16),
                ...List.generate(_document.requiredDocuments.length, (index) {
                  final isChecked = _completedRequirements.contains(index);
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: CheckboxListTile(
                      value: isChecked,
                      onChanged: (value) {
                        setState(() {
                          if (value == true) {
                            _completedRequirements.add(index);
                          } else {
                            _completedRequirements.remove(index);
                          }
                        });
                      },
                      title: Text(
                        _document.requiredDocuments[index],
                        style: TextStyle(
                          decoration: isChecked ? TextDecoration.lineThrough : null,
                          color: isChecked ? Colors.grey : null,
                        ),
                      ),
                      controlAffinity: ListTileControlAffinity.leading,
                      activeColor: AppTheme.primaryGreen,
                    ),
                  );
                }),
                const SizedBox(height: 24),
                
                // Common rejection reasons
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryRed.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppTheme.primaryRed.withOpacity(0.3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.warning_amber, color: AppTheme.primaryRed),
                          const SizedBox(width: 8),
                          Text(
                            'Common Rejection Reasons',
                            style: AppTextStyles.heading3.copyWith(color: AppTheme.primaryRed),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ...(_document.commonRejectionReasons).map((reason) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('• ', style: TextStyle(color: AppTheme.primaryRed)),
                              Expanded(
                                child: Text(
                                  reason,
                                  style: TextStyle(color: Colors.grey[800]),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                
                // Tips
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryGreen.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.lightbulb, color: AppTheme.primaryGreen),
                          const SizedBox(width: 8),
                          Text(
                            'Pro Tips',
                            style: AppTextStyles.heading3.copyWith(color: AppTheme.primaryGreen),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ...(_document.tips ?? []).map((tip) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('💡 '),
                              Expanded(
                                child: Text(
                                  tip,
                                  style: TextStyle(color: Colors.grey[800]),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                
                // Office information
                Text('Where to Apply', style: AppTextStyles.heading3),
                const SizedBox(height: 12),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.business, color: AppTheme.primaryGreen),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                _document.ministryName ?? '',
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                        if (_document.ministryAddress != null) ...[
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              const Icon(Icons.location_on, color: Colors.grey),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(_document.ministryAddress!),
                              ),
                            ],
                          ),
                        ],
                        if (_document.officialWebsite != null) ...[
                          const SizedBox(height: 12),
                          InkWell(
                            onTap: () async {
                              final url = Uri.parse(_document.officialWebsite!);
                              if (await canLaunchUrl(url)) {
                                await launchUrl(url);
                              }
                            },
                            child: Row(
                              children: [
                                const Icon(Icons.link, color: AppTheme.accentBlue),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    _document.officialWebsite!,
                                    style: const TextStyle(
                                      color: AppTheme.accentBlue,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                
                // Last updated
                Center(
                  child: Text(
                    'Last updated: ${_document.lastUpdated.month}/${_document.lastUpdated.year}',
                    style: TextStyle(color: Colors.grey[500], fontSize: 12),
                  ),
                ),
                const SizedBox(height: 32),
              ]),
            ),
          ),
        ],
      ),
      
      // Bottom action bar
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
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${_completedRequirements.length} of ${_document.requiredDocuments.length}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'documents ready',
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                  ],
                ),
              ),
              ElevatedButton.icon(
                onPressed: _completedRequirements.length == _document.requiredDocuments.length
                    ? () {
                        setState(() => _isCompleted = true);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Step marked as complete! 🎉'),
                            backgroundColor: AppTheme.primaryGreen,
                          ),
                        );
                      }
                    : null,
                icon: const Icon(Icons.check),
                label: const Text('Mark Complete'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: AppTheme.primaryGreen, size: 20),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(color: Colors.grey[600], fontSize: 12),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
