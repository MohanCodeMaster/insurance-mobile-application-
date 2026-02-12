import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../theme/app_theme.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        centerTitle: true,
        actions: [
          TextButton(onPressed: () {}, child: const Text('Clear All')),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _sectionTitle('Today'),
          _notificationItem(
            'Policy Renewal',
            'Your Vehicle Insurance #V-8821 is expiring in 5 days. Renew now to avoid lapse.',
            '2h ago',
            LucideIcons.alertTriangle,
            Colors.orange,
            true,
          ),
          _notificationItem(
            'Claim Approved',
            'Congratulations! Your claim #CLM-99021 has been approved for \$450.00.',
            '5h ago',
            LucideIcons.checkCircle,
            Colors.green,
            true,
          ),
          const SizedBox(height: 24),
          _sectionTitle('Yesterday'),
          _notificationItem(
            'New Reward Points',
            'You earned 500 points for referring Sarah Jenkins! Check your rewards.',
            '1d ago',
            LucideIcons.gift,
            Colors.purple,
            false,
          ),
          _notificationItem(
            'Payment Successful',
            'Monthly premium for Health Insurance has been successfully processed.',
            '1d ago',
            LucideIcons.creditCard,
            Colors.blue,
            false,
          ),
          const SizedBox(height: 24),
          _sectionTitle('Earlier this week'),
          _notificationItem(
            'Security Alert',
            'A new login was detected on your account from a Windows Device.',
            '3d ago',
            LucideIcons.shieldAlert,
            Colors.red,
            false,
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        title,
        style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: AppTheme.textGrey),
      ),
    );
  }

  Widget _notificationItem(String title, String desc, String time,
      IconData icon, Color color, bool isUnread) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isUnread ? color.withValues(alpha: 0.05) : AppTheme.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
            color: isUnread ? color.withValues(alpha: 0.1) : Colors.grey.shade100),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1), shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 15)),
                    Text(time,
                        style: const TextStyle(
                            color: AppTheme.textGrey, fontSize: 11)),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  desc,
                  style: const TextStyle(
                      color: AppTheme.textGrey, fontSize: 13, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
