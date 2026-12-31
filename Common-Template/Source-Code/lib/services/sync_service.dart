import 'api_client.dart';
import 'assessment_storage_service.dart';
import 'local_database_service.dart';
import 'notification_service.dart';

/// Coordinates syncing local assessments and alerts with the HTTPS backend.
class SyncService {
  SyncService({
    required SecureApiClient apiClient,
  }) : _apiClient = apiClient;

  final SecureApiClient _apiClient;

  Future<bool> syncAssessments() async {
    final assessments = AssessmentStorageService.instance.getAll();
    final payload = assessments
        .map(
          (a) => {
            'id': a.id,
            'category': a.category.type.name,
            'scorePercent': a.result.scorePercent,
            'updatedAt': a.updatedAt.toIso8601String(),
          },
        )
        .toList();

    await LocalDatabaseService.instance.put('cached_assessments', payload);

    try {
      await _apiClient.post('/assessments/sync', body: {'items': payload});
      return true;
    } catch (_) {
      // Offline or unreachable backend: local cache remains intact.
      return false;
    }
  }

  Future<void> fetchLatestAlerts() async {
    try {
      final response = await _apiClient.get('/alerts');
      final alerts = response['alerts'];
      if (alerts is List) {
        for (final item in alerts) {
          if (item is Map<String, dynamic>) {
            NotificationService.instance.addAlert(
              title: (item['title'] as String?) ?? 'Safety Alert',
              body: (item['body'] as String?) ?? '',
            );
          }
        }
      }
    } catch (_) {
      // Keep existing local/offline alerts when backend is unavailable.
    }
  }
}
