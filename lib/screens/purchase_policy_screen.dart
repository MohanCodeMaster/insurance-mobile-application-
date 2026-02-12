import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../theme/app_theme.dart';

class PurchasePolicyScreen extends StatefulWidget {
  const PurchasePolicyScreen({super.key});

  @override
  State<PurchasePolicyScreen> createState() => _PurchasePolicyScreenState();
}

class _PurchasePolicyScreenState extends State<PurchasePolicyScreen> {
  int _currentStep = 1;
  final int _totalSteps = 4;

  @override
  Widget build(BuildContext context) {
    if (_currentStep > _totalSteps) {
      return _buildSuccessScreen();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('New Policy'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Progress Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Row(
              children: [
                _stepIndicator(1, 'Info', _currentStep >= 1),
                _stepLine(_currentStep >= 2),
                _stepIndicator(2, 'Vehicle', _currentStep >= 2),
                _stepLine(_currentStep >= 3),
                _stepIndicator(3, 'Nominee', _currentStep >= 3),
                _stepLine(_currentStep >= 4),
                _stepIndicator(4, 'Pay', _currentStep >= 4),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: _buildCurrentStepContent(),
            ),
          ),

          // Action Footer
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 20,
                    offset: const Offset(0, -5)),
              ],
            ),
            child: Row(
              children: [
                if (_currentStep > 1)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => setState(() => _currentStep--),
                      child: const Text('Back'),
                    ),
                  )
                else
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                  ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() => _currentStep++);
                    },
                    child: Text(
                        _currentStep == _totalSteps ? 'Pay Now' : 'Continue'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentStepContent() {
    switch (_currentStep) {
      case 1:
        return _buildStep1();
      case 2:
        return _buildStep2();
      case 3:
        return _buildStep3();
      case 4:
        return _buildStep4();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildStep1() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Tell us about yourself',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Step 1 of 4: Personal Details',
            style: TextStyle(color: AppTheme.textGrey, fontSize: 14)),
        const SizedBox(height: 32),
        _buildTextField('Full Legal Name', 'e.g. Alex Johnson'),
        _buildTextField('Date of Birth', 'DD/MM/YYYY',
            suffixIcon: LucideIcons.calendar),
        const Text('Occupation', style: TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          decoration: const InputDecoration(),
          items: ['Engineer', 'Doctor', 'Teacher', 'Self-Employed']
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: (v) {},
          hint: const Text('Select Occupation'),
        ),
        _buildTextField('Address', 'Enter your full residential address',
            maxLines: 3),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildStep2() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Vehicle Details',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Step 2 of 4: Asset Information',
            style: TextStyle(color: AppTheme.textGrey, fontSize: 14)),
        const SizedBox(height: 32),
        _buildTextField('Vehicle Registration Number', 'e.g. ABC-1234'),
        _buildTextField('Engine Number', 'Enter engine number'),
        _buildTextField('Chassis Number', 'Enter chassis number'),
        const SizedBox(height: 8),
        Row(
          children: [
            Checkbox(
                value: true,
                onChanged: (v) {},
                activeColor: AppTheme.primaryBlue),
            const Text('Previous policy exists',
                style: TextStyle(color: AppTheme.textDark)),
          ],
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildStep3() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Nominee Details',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Step 3 of 4: Beneficiary Information',
            style: TextStyle(color: AppTheme.textGrey, fontSize: 14)),
        const SizedBox(height: 32),
        _buildTextField('Nominee Full Name', 'e.g. Sarah Johnson'),
        const Text('Relationship',
            style: TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          decoration: const InputDecoration(),
          items: ['Spouse', 'Child', 'Parent', 'Other']
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: (v) {},
          hint: const Text('Select Relationship'),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(child: _buildTextField('Nominee Age', 'e.g. 25')),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Gender',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _genderChip('Male', true),
                      const SizedBox(width: 8),
                      _genderChip('Female', false),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildStep4() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Payment & Checkout',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Step 4 of 4: Review and Pay',
            style: TextStyle(color: AppTheme.textGrey, fontSize: 14)),
        const SizedBox(height: 32),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.blue.shade100)),
          child: Column(
            children: [
              _priceRow('Base Premium', '\$850.00'),
              const SizedBox(height: 12),
              _priceRow('GST/Taxes (18%)', '\$153.00'),
              const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Divider()),
              _priceRow('Total Amount', '\$1,003.00', isBold: true),
            ],
          ),
        ),
        const SizedBox(height: 32),
        const Text('Select Payment Method',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 16),
        _paymentOption('Credit / Debit Card', LucideIcons.creditCard, true),
        _paymentOption('UPI (GPay, PhonePe)', LucideIcons.smartphone, false),
        _paymentOption('Net Banking', LucideIcons.landmark, false),
        const SizedBox(height: 40),
        const Center(
            child: Text('Secure SSL Encrypted Payment',
                style: TextStyle(color: AppTheme.textGrey, fontSize: 12))),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildSuccessScreen() {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: const BoxDecoration(
                    color: Colors.green, shape: BoxShape.circle),
                child: const Icon(LucideIcons.check,
                    color: Colors.white, size: 64),
              ),
              const SizedBox(height: 40),
              const Text('Payment Successful!',
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.green)),
              const SizedBox(height: 16),
              const Text('Your policy has been successfully issued.',
                  style: TextStyle(color: AppTheme.textGrey, fontSize: 16),
                  textAlign: TextAlign.center),
              const SizedBox(height: 40),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade200)),
                child: Column(
                  children: [
                    _priceRow('Transaction ID', 'TXN-982348509', isSmall: true),
                    const SizedBox(height: 8),
                    _priceRow('Amount Paid', '\$1,003.00', isSmall: true),
                  ],
                ),
              ),
              const SizedBox(height: 60),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(LucideIcons.download, size: 20),
                label: const Text('Download Receipt'),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () =>
                    Navigator.pushReplacementNamed(context, '/dashboard'),
                child: const Text('Go to Dashboard',
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, String hint,
      {IconData? suffixIcon, int maxLines = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 12),
        TextField(
          maxLines: maxLines,
          decoration: InputDecoration(
              hintText: hint,
              suffixIcon: suffixIcon != null
                  ? Icon(suffixIcon, size: 20, color: AppTheme.textGrey)
                  : null),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _genderChip(String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: isSelected ? AppTheme.primaryBlue : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
            color: isSelected ? AppTheme.primaryBlue : Colors.grey.shade300),
      ),
      child: Text(label,
          style: TextStyle(
              color: isSelected ? Colors.white : AppTheme.textDark,
              fontWeight: FontWeight.w600)),
    );
  }

  Widget _priceRow(String label, String value,
      {bool isBold = false, bool isSmall = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: TextStyle(
                fontSize: isSmall ? 13 : (isBold ? 18 : 14),
                color: isBold ? AppTheme.textDark : AppTheme.textGrey,
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
        Text(value,
            style: TextStyle(
                fontSize: isSmall ? 13 : (isBold ? 18 : 16),
                color: AppTheme.textDark,
                fontWeight: isBold ? FontWeight.bold : FontWeight.w600)),
      ],
    );
  }

  Widget _paymentOption(String label, IconData icon, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
            color: isSelected ? AppTheme.primaryBlue : Colors.grey.shade200,
            width: isSelected ? 2 : 1),
      ),
      child: Row(
        children: [
          Icon(icon,
              color: isSelected ? AppTheme.primaryBlue : AppTheme.textGrey),
          const SizedBox(width: 16),
          Text(label,
              style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: isSelected ? AppTheme.textDark : AppTheme.textGrey)),
          const Spacer(),
          if (isSelected)
            const Icon(LucideIcons.checkCircle2,
                color: AppTheme.primaryBlue, size: 20),
        ],
      ),
    );
  }

  Widget _stepIndicator(int step, String label, bool isActive) {
    return Column(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: isActive ? AppTheme.primaryBlue : Colors.grey.shade100,
            shape: BoxShape.circle,
            border: Border.all(
                color: isActive ? AppTheme.primaryBlue : Colors.grey.shade300),
          ),
          child: Center(
            child: Text(
              step.toString(),
              style: TextStyle(
                  color: isActive ? Colors.white : AppTheme.textGrey,
                  fontWeight: FontWeight.bold),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(label,
            style: TextStyle(
                fontSize: 10,
                color: isActive ? AppTheme.primaryBlue : AppTheme.textGrey,
                fontWeight: isActive ? FontWeight.bold : FontWeight.normal)),
      ],
    );
  }

  Widget _stepLine(bool isActive) {
    return Expanded(
      child: Container(
        height: 2,
        color: isActive ? AppTheme.primaryBlue : Colors.grey.shade200,
        margin: const EdgeInsets.only(bottom: 14),
      ),
    );
  }
}
