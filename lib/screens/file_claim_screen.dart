import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../theme/app_theme.dart';

class FileClaimScreen extends StatefulWidget {
  const FileClaimScreen({super.key});

  @override
  State<FileClaimScreen> createState() => _FileClaimScreenState();
}

class _FileClaimScreenState extends State<FileClaimScreen> {
  int _currentStep = 1;
  final int _totalSteps = 3;

  @override
  Widget build(BuildContext context) {
    if (_currentStep > _totalSteps) {
      return _buildSuccessScreen();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('New Claim'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Progress Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
            child: Row(
              children: [
                _stepIndicator(1, 'Details', _currentStep >= 1),
                _stepLine(_currentStep >= 2),
                _stepIndicator(2, 'Evidence', _currentStep >= 2),
                _stepLine(_currentStep >= 3),
                _stepIndicator(3, 'Review', _currentStep >= 3),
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
                    child: Text(_currentStep == _totalSteps
                        ? 'Submit Claim'
                        : 'Continue'),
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
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildStep1() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Incident Details',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Step 1 of 3: General Information',
            style: TextStyle(color: AppTheme.textGrey, fontSize: 14)),
        const SizedBox(height: 32),
        const Text('Select Policy',
            style: TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          decoration: const InputDecoration(),
          items: [
            'Car Insurance - #POL-2024-001',
            'Health Insurance - #POL-2024-005'
          ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
          onChanged: (v) {},
          hint: const Text('Select active policy'),
        ),
        const SizedBox(height: 24),
        _buildTextField('Date of Incident', 'DD/MM/YYYY',
            suffixIcon: LucideIcons.calendar),
        const Text('Type of Incident',
            style: TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          decoration: const InputDecoration(),
          items: ['Accident', 'Theft', 'Third Party Damage', 'Other']
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: (v) {},
          hint: const Text('What happened?'),
        ),
        const SizedBox(height: 24),
        _buildTextField(
            'Description', 'Provide a brief summary of the incident...',
            maxLines: 4),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildStep2() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Evidence & Uploads',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Step 2 of 3: Visual Proof',
            style: TextStyle(color: AppTheme.textGrey, fontSize: 14)),
        const SizedBox(height: 32),
        const Text('Photos of Damage',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 16),
        Row(
          children: [
            _uploadBox('Front View'),
            const SizedBox(width: 12),
            _uploadBox('Back View'),
            const SizedBox(width: 12),
            _uploadBox('Side View'),
          ],
        ),
        const SizedBox(height: 32),
        const Text('Required Documents',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 16),
        _documentUploadRow('Driving License', LucideIcons.fileText, true),
        _documentUploadRow('FIR Copy (Optional)', LucideIcons.fileText, false),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildStep3() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Final Review',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Step 3 of 3: Summary & Submission',
            style: TextStyle(color: AppTheme.textGrey, fontSize: 14)),
        const SizedBox(height: 32),
        _summaryItem('Policy', 'Car Insurance - #POL-2024-001'),
        _summaryItem('Incident Date', 'Oct 14, 2024'),
        _summaryItem('Type', 'Minor Accident'),
        _summaryItem('Description',
            'Collision at the intersection of Main St and 5th Ave.'),
        const Divider(height: 40),
        const Text('Uploaded Evidence',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        const SizedBox(height: 12),
        Row(
          children: [
            Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8)),
                child: const Icon(LucideIcons.image, color: AppTheme.textGrey)),
            const SizedBox(width: 8),
            Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8)),
                child: const Icon(LucideIcons.image, color: AppTheme.textGrey)),
            const SizedBox(width: 8),
            const Text('+2 more...',
                style: TextStyle(color: AppTheme.textGrey, fontSize: 12)),
          ],
        ),
        const SizedBox(height: 40),
        Row(
          children: [
            Checkbox(
                value: false,
                onChanged: (v) {},
                activeColor: AppTheme.primaryBlue),
            const Expanded(
                child: Text(
                    'I hereby certify that the information provided is true and correct to the best of my knowledge.',
                    style: TextStyle(fontSize: 12, color: AppTheme.textGrey))),
          ],
        ),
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
                decoration: BoxDecoration(
                    color: Colors.orange.shade100, shape: BoxShape.circle),
                child: const Icon(LucideIcons.fileClock,
                    color: Colors.orange, size: 48),
              ),
              const SizedBox(height: 40),
              const Text('Claim Filed Successfully!',
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textDark)),
              const SizedBox(height: 16),
              const Text(
                  'Your claim #CLM-10923 is now under review. You can track its status in the Claims dashboard.',
                  style: TextStyle(color: AppTheme.textGrey, fontSize: 16),
                  textAlign: TextAlign.center),
              const SizedBox(height: 60),
              ElevatedButton(
                onPressed: () =>
                    Navigator.pushReplacementNamed(context, '/dashboard'),
                child: const Text('Back to Dashboard'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _uploadBox(String label) {
    return Expanded(
      child: Column(
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Container(
              decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                      color: Colors.grey.shade200, style: BorderStyle.solid)),
              child: const Center(
                  child: Icon(LucideIcons.camera, color: AppTheme.textGrey)),
            ),
          ),
          const SizedBox(height: 8),
          Text(label,
              style: const TextStyle(fontSize: 10, color: AppTheme.textGrey)),
        ],
      ),
    );
  }

  Widget _documentUploadRow(String label, IconData icon, bool isUploaded) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200)),
      child: Row(
        children: [
          Icon(icon, color: AppTheme.primaryBlue, size: 20),
          const SizedBox(width: 12),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          const Spacer(),
          if (isUploaded)
            const Text('Uploaded',
                style: TextStyle(
                    color: Colors.green,
                    fontSize: 12,
                    fontWeight: FontWeight.bold))
          else
            const Icon(LucideIcons.upload, size: 16, color: AppTheme.textGrey),
        ],
      ),
    );
  }

  Widget _summaryItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(color: AppTheme.textGrey, fontSize: 12)),
          const SizedBox(height: 4),
          Text(value,
              style:
                  const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
        ],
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
