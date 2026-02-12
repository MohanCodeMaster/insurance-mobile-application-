import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../theme/app_theme.dart';

class PoliciesScreen extends StatelessWidget {
  const PoliciesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Policies'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // Search Bar
            TextField(
              decoration: InputDecoration(
                hintText: 'Search policies...',
                prefixIcon: const Icon(LucideIcons.search,
                    size: 20, color: AppTheme.textGrey),
                fillColor: AppTheme.white,
              ),
            ),
            const SizedBox(height: 24),

            // Filter Tabs
            Row(
              children: [
                _filterChip('All', true),
                const SizedBox(width: 12),
                _filterChip('Active', false),
                const SizedBox(width: 12),
                _filterChip('Expired', false),
              ],
            ),
            const SizedBox(height: 32),

            // Policy Items
            _detailedPolicyItem(
              'Comprehensive Health',
              'Policy ID: #H-2023-8821',
              'Active',
              '\$120.00 / month',
              'Renews: Dec 12, 2024',
              LucideIcons.heartPulse,
              Colors.red,
            ),
            const SizedBox(height: 16),
            _detailedPolicyItem(
              'Tesla Model 3',
              'Policy ID: #V-2023-4412',
              'Active',
              '\$185.00 / month',
              'Renews: Jan 05, 2025',
              LucideIcons.car,
              Colors.blue,
            ),
            const SizedBox(height: 16),
            _detailedPolicyItem(
              'Home Protection',
              'Policy ID: #RE-2023-9901',
              'Expiring Soon',
              '\$210.00 / month',
              'Renews: Oct 30, 2024',
              LucideIcons.home,
              Colors.indigo,
            ),
            const SizedBox(height: 16),
            _detailedPolicyItem(
              'Term Life Insurance',
              'Policy ID: #L-2023-1120',
              'Active',
              '\$45.00 / month',
              'Renews: Feb 20, 2025',
              LucideIcons.users,
              Colors.teal,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, '/purchase'),
        backgroundColor: AppTheme.primaryBlue,
        icon: const Icon(LucideIcons.plus, color: Colors.white),
        label: const Text('Add Policy',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _filterChip(String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: isSelected ? AppTheme.primaryBlue : AppTheme.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
            color: isSelected ? AppTheme.primaryBlue : Colors.grey.shade200),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : AppTheme.textGrey,
          fontWeight: FontWeight.w600,
          fontSize: 14,
        ),
      ),
    );
  }

  Widget _detailedPolicyItem(
    String title,
    String id,
    String status,
    String price,
    String renewDate,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 18)),
                    Text(id,
                        style: const TextStyle(
                            color: AppTheme.textGrey, fontSize: 13)),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: status == 'Active'
                      ? Colors.green.withOpacity(0.1)
                      : Colors.orange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: status == 'Active' ? Colors.green : Colors.orange,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Divider(height: 1),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Premium Amount',
                      style: TextStyle(color: AppTheme.textGrey, fontSize: 12)),
                  const SizedBox(height: 4),
                  Text(price,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 14)),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text('Renewal Date',
                      style: TextStyle(color: AppTheme.textGrey, fontSize: 12)),
                  const SizedBox(height: 4),
                  Text(renewDate,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 14)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
