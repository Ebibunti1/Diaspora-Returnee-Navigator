import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

// Key for storing completed document IDs
const String kDocumentBoxName = 'documents_box';
const String kCompletedDocsKey = 'completed_docs';

final documentRepositoryProvider = Provider<DocumentRepository>((ref) {
  return DocumentRepository();
});

class DocumentRepository {
  late Box _box;

  Future<void> init() async {
    _box = await Hive.openBox(kDocumentBoxName);
  }

  // Get list of completed document IDs
  List<String> getCompletedDocumentIds() {
    if (!_box.isOpen) return [];
    return List<String>.from(_box.get(kCompletedDocsKey, defaultValue: []) as List);
  }

  // Toggle document completion status
  Future<void> toggleDocumentCompletion(String docId) async {
    final completed = getCompletedDocumentIds();
    if (completed.contains(docId)) {
      completed.remove(docId);
    } else {
      completed.add(docId);
    }
    await _box.put(kCompletedDocsKey, completed);
  }

  bool isDocumentCompleted(String docId) {
     return getCompletedDocumentIds().contains(docId);
  }
}
