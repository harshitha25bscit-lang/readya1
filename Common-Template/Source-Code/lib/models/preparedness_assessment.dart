import 'disaster_category.dart';

class AssessmentQuestion {
  const AssessmentQuestion({
    required this.id,
    required this.prompt,
    required this.weight,
  });

  final String id;
  final String prompt;
  final int weight;
}

class AssessmentResult {
  const AssessmentResult({
    required this.category,
    required this.scorePercent,
    required this.answeredYes,
    required this.totalQuestions,
    required this.missingActions,
  });

  final DisasterCategory category;
  final int scorePercent;
  final int answeredYes;
  final int totalQuestions;
  final List<AssessmentQuestion> missingActions;

  String get readinessLevel {
    if (scorePercent >= 80) return 'High Readiness';
    if (scorePercent >= 50) return 'Moderate Readiness';
    return 'Needs Attention';
  }
}

abstract final class PreparednessAssessmentBank {
  static List<AssessmentQuestion> questionsFor(DisasterType type) {
    return switch (type) {
      DisasterType.flood => const [
          AssessmentQuestion(
            id: 'f1',
            prompt: 'Do you have 3 days of drinking water stored?',
            weight: 30,
          ),
          AssessmentQuestion(
            id: 'f2',
            prompt: 'Are important documents in a waterproof pouch?',
            weight: 25,
          ),
          AssessmentQuestion(
            id: 'f3',
            prompt: 'Do you know your nearest high-ground evacuation route?',
            weight: 25,
          ),
          AssessmentQuestion(
            id: 'f4',
            prompt: 'Do you have a battery-powered flashlight & radio?',
            weight: 20,
          ),
        ],
      DisasterType.earthquake => const [
          AssessmentQuestion(
            id: 'e1',
            prompt: 'Are heavy shelves and furniture anchored to walls?',
            weight: 30,
          ),
          AssessmentQuestion(
            id: 'e2',
            prompt: 'Does everyone know Drop, Cover, and Hold On?',
            weight: 25,
          ),
          AssessmentQuestion(
            id: 'e3',
            prompt: 'Do you know how to shut off gas and water mains?',
            weight: 25,
          ),
          AssessmentQuestion(
            id: 'e4',
            prompt: 'Is a first-aid kit easily accessible?',
            weight: 20,
          ),
        ],
      DisasterType.fire => const [
          AssessmentQuestion(
            id: 'fi1',
            prompt: 'Are smoke alarms tested within the last 6 months?',
            weight: 30,
          ),
          AssessmentQuestion(
            id: 'fi2',
            prompt: 'Do you have a working fire extinguisher on each floor?',
            weight: 25,
          ),
          AssessmentQuestion(
            id: 'fi3',
            prompt: 'Have you practiced two exit routes from every room?',
            weight: 25,
          ),
          AssessmentQuestion(
            id: 'fi4',
            prompt: 'Is there an outdoor family meeting point?',
            weight: 20,
          ),
        ],
      _ => const [
          AssessmentQuestion(
            id: 'g1',
            prompt: 'Do you have a 72-hour emergency supply kit ready?',
            weight: 30,
          ),
          AssessmentQuestion(
            id: 'g2',
            prompt: 'Are emergency contacts saved offline and on paper?',
            weight: 25,
          ),
          AssessmentQuestion(
            id: 'g3',
            prompt: 'Do you have backup power banks charged for phones?',
            weight: 25,
          ),
          AssessmentQuestion(
            id: 'g4',
            prompt: 'Does your household have a communication plan?',
            weight: 20,
          ),
        ],
    };
  }

  static AssessmentResult calculateScore({
    required DisasterCategory category,
    required Map<String, bool> answers,
  }) {
    final questions = questionsFor(category.type);
    var totalWeight = 0;
    var earnedWeight = 0;
    var yesCount = 0;
    final missing = <AssessmentQuestion>[];

    for (final q in questions) {
      totalWeight += q.weight;
      if (answers[q.id] == true) {
        earnedWeight += q.weight;
        yesCount++;
      } else {
        missing.add(q);
      }
    }

    final percent =
        totalWeight == 0 ? 0 : ((earnedWeight / totalWeight) * 100).round();
    return AssessmentResult(
      category: category,
      scorePercent: percent,
      answeredYes: yesCount,
      totalQuestions: questions.length,
      missingActions: missing,
    );
  }
}
