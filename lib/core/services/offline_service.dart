import 'package:hive_flutter/hive_flutter.dart';

class OfflineService {
  static const String userBoxName = 'user_data';
  static const String documentsBoxName = 'documents';
  static const String cultureBoxName = 'culture_videos';
  static const String salaryBoxName = 'salary_data';
  static const String mentorsBoxName = 'mentors';
  static const String checklistBoxName = 'checklist_progress';

  static late Box userBox;
  static late Box documentsBox;
  static late Box cultureBox;
  static late Box salaryBox;
  static late Box mentorsBox;
  static late Box checklistBox;

  static Future<void> initialize() async {
    userBox = await Hive.openBox(userBoxName);
    documentsBox = await Hive.openBox(documentsBoxName);
    cultureBox = await Hive.openBox(cultureBoxName);
    salaryBox = await Hive.openBox(salaryBoxName);
    mentorsBox = await Hive.openBox(mentorsBoxName);
    checklistBox = await Hive.openBox(checklistBoxName);
  }

  // User data
  static Future<void> saveUserProfile(Map<String, dynamic> profile) async {
    await userBox.put('profile', profile);
  }

  static Map<String, dynamic>? getUserProfile() {
    return userBox.get('profile');
  }

  // Checklist progress
  static Future<void> saveChecklistProgress(String documentId, Map<String, dynamic> progress) async {
    await checklistBox.put(documentId, progress);
  }

  static Map<String, dynamic>? getChecklistProgress(String documentId) {
    return checklistBox.get(documentId);
  }

  // Documents cache
  static Future<void> cacheDocuments(List<Map<String, dynamic>> documents) async {
    await documentsBox.put('all_documents', documents);
    await documentsBox.put('last_updated', DateTime.now().toIso8601String());
  }

  static List<Map<String, dynamic>>? getCachedDocuments() {
    final data = documentsBox.get('all_documents');
    if (data != null) {
      return List<Map<String, dynamic>>.from(data);
    }
    return null;
  }

  // Culture videos cache
  static Future<void> cacheCultureVideos(List<Map<String, dynamic>> videos) async {
    await cultureBox.put('all_videos', videos);
    await cultureBox.put('last_updated', DateTime.now().toIso8601String());
  }

  static List<Map<String, dynamic>>? getCachedCultureVideos() {
    final data = cultureBox.get('all_videos');
    if (data != null) {
      return List<Map<String, dynamic>>.from(data);
    }
    return null;
  }

  // Salary data cache
  static Future<void> cacheSalaryData(Map<String, dynamic> data) async {
    await salaryBox.put('salary_data', data);
    await salaryBox.put('last_updated', DateTime.now().toIso8601String());
  }

  static Map<String, dynamic>? getCachedSalaryData() {
    return salaryBox.get('salary_data');
  }

  // Clear all caches
  static Future<void> clearAllCaches() async {
    await userBox.clear();
    await documentsBox.clear();
    await cultureBox.clear();
    await salaryBox.clear();
    await mentorsBox.clear();
    await checklistBox.clear();
  }

  // Check if data is stale (older than 24 hours)
  static bool isDataStale(String boxName) {
    Box box;
    switch (boxName) {
      case documentsBoxName:
        box = documentsBox;
        break;
      case cultureBoxName:
        box = cultureBox;
        break;
      case salaryBoxName:
        box = salaryBox;
        break;
      default:
        return true;
    }
    
    final lastUpdated = box.get('last_updated');
    if (lastUpdated == null) return true;
    
    final lastUpdateTime = DateTime.parse(lastUpdated);
    final difference = DateTime.now().difference(lastUpdateTime);
    return difference.inHours > 24;
  }
}
