import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../theme/app_theme.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  double _coverageAmount = 500000;
  String _policyType = 'Health';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Premium Calculator'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Estimate your monthly premium in seconds.',
              style: TextStyle(fontSize: 16, color: AppTheme.textGrey),
            ),
            const SizedBox(height: 32),

            // Select Insurance Type
            const Text('Insurance Type',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _typeButton('Health', LucideIcons.heartPulse),
                _typeButton('Vehicle', LucideIcons.car),
                _typeButton('Home', LucideIcons.home),
              ],
            ),
            const SizedBox(height: 32),

            // Coverage Slider
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Coverage Amount',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                Text(
                  '\$${(_coverageAmount / 1000).toInt()}k',
                  style: const TextStyle(
                      color: AppTheme.primaryBlue,
                      fontWeight: FontWeight.bold,
                      fontSize: 18),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Slider(
              value: _coverageAmount,
              min: 50000,
              max: 2000000,
              divisions: 39,
              activeColor: AppTheme.primaryBlue,
              onChanged: (val) => setState(() => _coverageAmount = val),
            ),
            const SizedBox(height: 40),

            // Form Fields
            const Text('Quick Details',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            const TextField(
              decoration: InputDecoration(
                hintText: 'Your Age',
                prefixIcon: Icon(LucideIcons.user, size: 20),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            const TextField(
              decoration: InputDecoration(
                hintText: 'Zip Code',
                prefixIcon: Icon(LucideIcons.mapPin, size: 20),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 48),

            // Result Card
            Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: AppTheme.primaryBlue,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primaryBlue.withValues(alpha: 0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Text('Estimated Premium',
                      style: TextStyle(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 8),
                  const Text(
                    '\$85.50 / mo',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 40,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppTheme.primaryBlue,
                      minimumSize: const Size(double.infinity, 56),
                    ),
                    child: const Text('Get Full Quote'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _typeButton(String type, IconData icon) {
    bool isSelected = _policyType == type;
    return GestureDetector(
      onTap: () => setState(() => _policyType = type),
      child: Container(
        width: 100,
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primaryBlue : AppTheme.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
              color: isSelected ? AppTheme.primaryBlue : Colors.grey.shade200),
        ),
        child: Column(
          children: [
            Icon(icon,
                color: isSelected ? Colors.white : AppTheme.textGrey, size: 28),
            const SizedBox(height: 8),
            Text(
              type,
              style: TextStyle(
                color: isSelected ? Colors.white : AppTheme.textGrey,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
