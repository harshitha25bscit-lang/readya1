import '../models/disaster_category.dart';
import '../models/preparedness_assessment.dart';

class SavedAssessment {
  SavedAssessment({
    required this.id,
    required this.category,
    required this.answers,
    required this.result,
    required this.updatedAt,
  });

  final String id;
  final DisasterCategory category;
  final Map<String, bool> answers;
  final AssessmentResult result;
  final DateTime updatedAt;
}

class AssessmentStorageService {
  AssessmentStorageService._();
  static final AssessmentStorageService instance = AssessmentStorageService._();

  final List<SavedAssessment> _items = [];

  List<SavedAssessment> getAll() => List.unmodifiable(_items);

  SavedAssessment save({
    required DisasterCategory category,
    required Map<String, bool> answers,
  }) {
    final result = PreparednessAssessmentBank.calculateScore(
      category: category,
      answers: answers,
    );
    final entry = SavedAssessment(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      category: category,
      answers: Map<String, bool>.from(answers),
      result: result,
      updatedAt: DateTime.now(),
    );
    _items.insert(0, entry);
    return entry;
  }

  SavedAssessment? update({
    required String id,
    required Map<String, bool> answers,
  }) {
    final index = _items.indexWhere((e) => e.id == id);
    if (index == -1) return null;
    final existing = _items[index];
    final result = PreparednessAssessmentBank.calculateScore(
      category: existing.category,
      answers: answers,
    );
    final updated = SavedAssessment(
      id: existing.id,
      category: existing.category,
      answers: Map<String, bool>.from(answers),
      result: result,
      updatedAt: DateTime.now(),
    );
    _items[index] = updated;
    return updated;
  }

  bool delete(String id) {
    final before = _items.length;
    _items.removeWhere((e) => e.id == id);
    return _items.length < before;
  }
}
