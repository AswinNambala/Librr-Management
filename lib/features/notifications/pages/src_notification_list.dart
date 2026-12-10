import 'package:material_ui/material_ui.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:intl/intl.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/data/models/notifications/notification_class.dart';
import 'package:librrr_management/core/helpers/appbar_for_all.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  Future<void> _confirmClearAll(
      BuildContext context, Box<NotificationClass> box) async {
    final c = context.appColors;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear all notifications?'),
        content: const Text('This cannot be undone.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel')),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Clear All', style: TextStyle(color: c.error)),
          ),
        ],
      ),
    );
    if (confirm == true) {
      await box.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final box = Hive.box<NotificationClass>('notifications');

    return Scaffold(
      backgroundColor: c.background,
      appBar:
          const AppBarForAll(appBarTitle: 'Notifications', navToBorrow: false),
      body: ValueListenableBuilder(
        valueListenable: box.listenable(),
        builder: (context, Box<NotificationClass> box, _) {
          if (box.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.notifications_none_rounded,
                      size: 48, color: c.outline),
                  const SizedBox(height: 12),
                  Text('No notifications',
                      style: Theme.of(context).textTheme.titleMedium),
                ],
              ),
            );
          }

          final notifications = box.values.toList().reversed.toList();
          return Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${box.length} Notifications',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: c.onSurfaceVariant,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                    TextButton(
                      onPressed: () => _confirmClearAll(context, box),
                      child: Text(
                        'Clear All',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: c.error,
                            ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.only(bottom: 16),
                    itemCount: notifications.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final notification = notifications[index];
                      final isLate = notification.title
                          .toLowerCase()
                          .contains('late');
                      return Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: isDark
                              ? c.surfaceContainerLow
                              : c.surfaceContainerLowest,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: c.outlineVariant),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                color: isLate
                                    ? c.errorContainer
                                    : c.warningContainer,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                isLate
                                    ? Icons.warning_amber_rounded
                                    : Icons.notifications_outlined,
                                color: isLate
                                    ? c.onErrorContainer
                                    : c.onWarningContainer,
                                size: 22,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          notification.title,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        DateFormat('dd MMM, hh:mm a')
                                            .format(notification.time),
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelSmall,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    notification.body,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(height: 1.4),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
