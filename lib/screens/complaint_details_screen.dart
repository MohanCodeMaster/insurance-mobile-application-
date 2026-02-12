import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../theme/app_theme.dart';
import '../models/complaint.dart';

class ComplaintDetailsScreen extends StatelessWidget {
  const ComplaintDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Complaint complaint =
        ModalRoute.of(context)!.settings.arguments as Complaint;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Complaint Details'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: _getStatusColor(complaint.status)
                        .withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    complaint.status.toUpperCase(),
                    style: TextStyle(
                      color: _getStatusColor(complaint.status),
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
                Text(
                  'Priority: ${complaint.priority}',
                  style: TextStyle(
                    color: _getPriorityColor(complaint.priority),
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              complaint.title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Ticket ID: ${complaint.id}',
              style: const TextStyle(color: AppTheme.textGrey, fontSize: 13),
            ),
            const Divider(height: 48),
            const Text(
              'Description',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 12),
            Text(
              complaint.description,
              style: const TextStyle(
                  color: AppTheme.textDark, fontSize: 15, height: 1.5),
            ),
            const SizedBox(height: 40),
            const Text(
              'Activity History',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 20),
            _activityItem(
              'Complaint Registered',
              'Your issue has been logged and assigned to a support agent.',
              'Just now',
              LucideIcons.filePlus,
              true,
            ),
            _activityItem(
              'Review in Progress',
              'Our team is examining the details of your request.',
              'Scheduled',
              LucideIcons.search,
              false,
            ),
            const SizedBox(height: 40),
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(LucideIcons.messageSquare, size: 20),
              label: const Text('Add a Comment'),
            ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'open':
        return Colors.blue;
      case 'in progress':
        return Colors.orange;
      case 'resolved':
        return Colors.green;
      default:
        return AppTheme.textGrey;
    }
  }

  Color _getPriorityColor(String priority) {
    switch (priority.toLowerCase()) {
      case 'high':
        return Colors.red;
      case 'medium':
        return Colors.orange;
      case 'low':
        return Colors.green;
      default:
        return AppTheme.textGrey;
    }
  }

  Widget _activityItem(
      String title, String desc, String time, IconData icon, bool isFirst) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isFirst ? AppTheme.primaryBlue : Colors.grey.shade100,
                shape: BoxShape.circle,
              ),
              child: Icon(icon,
                  color: isFirst ? Colors.white : AppTheme.textGrey, size: 16),
            ),
            Container(width: 2, height: 40, color: Colors.grey.shade200),
          ],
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
                          fontWeight: FontWeight.bold, fontSize: 14)),
                  Text(time,
                      style: const TextStyle(
                          color: AppTheme.textGrey, fontSize: 11)),
                ],
              ),
              const SizedBox(height: 4),
              Text(desc,
                  style:
                      const TextStyle(color: AppTheme.textGrey, fontSize: 13)),
            ],
          ),
        ),
      ],
    );
  }
}
