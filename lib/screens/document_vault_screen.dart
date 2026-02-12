import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../theme/app_theme.dart';

class DocumentVaultScreen extends StatelessWidget {
  const DocumentVaultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Document Vault'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Documents
            TextField(
              decoration: InputDecoration(
                hintText: 'Search documents...',
                prefixIcon: const Icon(LucideIcons.search,
                    size: 20, color: AppTheme.textGrey),
                fillColor: AppTheme.white,
              ),
            ),
            const SizedBox(height: 32),

            const Text(
              'Categories',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _categoryIcon(LucideIcons.fileText, 'Policies', Colors.blue),
                _categoryIcon(
                    LucideIcons.clipboardList, 'Claims', Colors.orange),
                _categoryIcon(LucideIcons.creditCard, 'Receipts', Colors.green),
                _categoryIcon(
                    LucideIcons.userSquare, 'ID Cards', Colors.purple),
              ],
            ),
            const SizedBox(height: 32),

            const Text(
              'Recent Documents',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _documentTile('Health_Policy_2024.pdf', 'Oct 12, 2024 • 1.2 MB',
                LucideIcons.fileText),
            _documentTile('Vehicle_ID_Card.png', 'Sep 05, 2024 • 450 KB',
                LucideIcons.userSquare),
            _documentTile('Claim_Settlement_Receipt.pdf',
                'Aug 28, 2024 • 850 KB', LucideIcons.creditCard),
            _documentTile('Home_Insurance_Terms.pdf', 'Jul 15, 2024 • 2.4 MB',
                LucideIcons.fileText),

            const SizedBox(height: 32),
            // Storage Summary Card
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppTheme.secondaryBlue,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Storage Usage',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      Text('45% used',
                          style: TextStyle(
                              color: AppTheme.primaryBlue,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(
                    value: 0.45,
                    backgroundColor: Colors.white,
                    valueColor: const AlwaysStoppedAnimation<Color>(
                        AppTheme.primaryBlue),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    '225 MB of 500 MB',
                    style: TextStyle(color: AppTheme.textGrey, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppTheme.primaryBlue,
        child: const Icon(LucideIcons.upload, color: Colors.white),
      ),
    );
  }

  Widget _categoryIcon(IconData icon, String label, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(width: 8),
        const SizedBox(height: 8),
        Text(label,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _documentTile(String name, String details, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppTheme.primaryBlue, size: 28),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 14)),
                Text(details,
                    style: const TextStyle(
                        color: AppTheme.textGrey, fontSize: 12)),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(LucideIcons.moreVertical,
                size: 20, color: AppTheme.textGrey),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
