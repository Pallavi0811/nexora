import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/models/notification_model.dart';
import '../../shared/app_state.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppState();
    final notifs = appState.notifications;

    return Scaffold(
      appBar: AppBar(title: const Text('Business Alerts & Notifications')),
      body: SafeArea(
        child: notifs.isEmpty
            ? const Center(child: Text('No notifications'))
            : ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: notifs.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final item = notifs[index];
                  return InkWell(
                    onTap: () {
                      appState.markNotificationRead(item.id);
                      if (item.targetRoute != null) {
                        Navigator.pushNamed(context, item.targetRoute!);
                      }
                    },
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: item.isRead ? Colors.white : AppColors.primaryLight.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: item.isRead ? AppColors.cardBorder : AppColors.primary.withOpacity(0.4)),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(_getIcon(item.type), color: AppColors.primary, size: 22),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item.title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
                                const SizedBox(height: 4),
                                Text(item.message, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }

  IconData _getIcon(NotificationType type) {
    switch (type) {
      case NotificationType.order:
        return Icons.shopping_bag_rounded;
      case NotificationType.priceAlert:
        return Icons.price_check_rounded;
      case NotificationType.demandSurge:
        return Icons.trending_up_rounded;
      case NotificationType.marketing:
        return Icons.campaign_rounded;
      case NotificationType.copilot:
        return Icons.auto_awesome;
    }
  }
}
