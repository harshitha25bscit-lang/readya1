enum AlertSeverity { info, warning, critical }

class SafetyNotification {
  SafetyNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.severity,
    required this.timestamp,
    this.isRead = false,
  });

  final String id;
  final String title;
  final String body;
  final AlertSeverity severity;
  final DateTime timestamp;
  bool isRead;
}

class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  final List<SafetyNotification> _notifications = [
    SafetyNotification(
      id: 'n1',
      title: 'Weekly Readiness Check',
      body: 'Review your 72-hour emergency kit and water supply.',
      severity: AlertSeverity.info,
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    SafetyNotification(
      id: 'n2',
      title: 'Weather Advisory',
      body: 'Heavy rain expected this week. Check your Flood Readiness score.',
      severity: AlertSeverity.warning,
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];

  List<SafetyNotification> getAll() => List.unmodifiable(_notifications);

  int get unreadCount => _notifications.where((n) => !n.isRead).length;

  void markAsRead(String id) {
    final index = _notifications.indexWhere((n) => n.id == id);
    if (index != -1) _notifications[index].isRead = true;
  }

  void markAllAsRead() {
    for (final n in _notifications) {
      n.isRead = true;
    }
  }

  void addAlert({
    required String title,
    required String body,
    AlertSeverity severity = AlertSeverity.info,
  }) {
    _notifications.insert(
      0,
      SafetyNotification(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: title,
        body: body,
        severity: severity,
        timestamp: DateTime.now(),
      ),
    );
  }

  void dismiss(String id) {
    _notifications.removeWhere((n) => n.id == id);
  }
}
