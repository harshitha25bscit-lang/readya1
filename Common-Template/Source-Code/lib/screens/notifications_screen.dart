import 'package:material_ui/material_ui.dart';

import '../services/notification_service.dart';
import '../theme/app_theme.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final _service = NotificationService.instance;

  Color _severityColor(AlertSeverity severity) {
    return switch (severity) {
      AlertSeverity.critical => AppColors.errorRed,
      AlertSeverity.warning => AppColors.accentOrange,
      AlertSeverity.info => AppColors.primaryBlue,
    };
  }

  IconData _severityIcon(AlertSeverity severity) {
    return switch (severity) {
      AlertSeverity.critical => Icons.error_outline,
      AlertSeverity.warning => Icons.warning_amber_rounded,
      AlertSeverity.info => Icons.notifications_active_outlined,
    };
  }

  @override
  Widget build(BuildContext context) {
    final items = _service.getAll();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Safety Alerts'),
        actions: [
          if (_service.unreadCount > 0)
            TextButton(
              onPressed: () => setState(() => _service.markAllAsRead()),
              child: const Text('Mark all read'),
            ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: items.isEmpty
              ? const Center(child: Text('No active notifications.'))
              : ListView.builder(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];
                    final color = _severityColor(item.severity);

                    return Card(
                      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                      color: item.isRead
                          ? AppColors.crispWhite
                          : AppColors.softBlue.withValues(alpha: 0.45),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: color,
                          child: Icon(
                            _severityIcon(item.severity),
                            color: AppColors.crispWhite,
                          ),
                        ),
                        title: Text(
                          item.title,
                          style: TextStyle(
                            fontWeight: item.isRead
                                ? FontWeight.w500
                                : FontWeight.w700,
                          ),
                        ),
                        subtitle: Text(item.body),
                        onTap: () =>
                            setState(() => _service.markAsRead(item.id)),
                        trailing: IconButton(
                          icon: const Icon(Icons.close, size: 18),
                          onPressed: () =>
                              setState(() => _service.dismiss(item.id)),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}
