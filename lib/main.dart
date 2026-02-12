import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'screens/login_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/policies_screen.dart';
import 'screens/claims_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/calculator_screen.dart';
import 'screens/support_screen.dart';
import 'screens/document_vault_screen.dart';
import 'screens/policy_details_screen.dart';
import 'screens/network_locator_screen.dart';
import 'screens/rewards_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/purchase_policy_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/file_claim_screen.dart';
import 'screens/complaint_submission_screen.dart';
import 'screens/complaint_details_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const InsuranceApp());
}

class InsuranceApp extends StatelessWidget {
  const InsuranceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Shield Insurance',
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/dashboard': (context) => const MainNavigationWrapper(),
        '/calculator': (context) => const CalculatorScreen(),
        '/support': (context) => const SupportScreen(),
        '/vault': (context) => const DocumentVaultScreen(),
        '/policy-details': (context) => const PolicyDetailsScreen(),
        '/network-locator': (context) => const NetworkLocatorScreen(),
        '/rewards': (context) => const RewardsScreen(),
        '/notifications': (context) => const NotificationsScreen(),
        '/purchase': (context) => const PurchasePolicyScreen(),
        '/signup': (context) => const SignupScreen(),
        '/file-claim': (context) => const FileClaimScreen(),
        '/complaint-submit': (context) => const ComplaintSubmissionScreen(),
        '/complaint-details': (context) => const ComplaintDetailsScreen(),
      },
    );
  }
}

class MainNavigationWrapper extends StatefulWidget {
  const MainNavigationWrapper({super.key});

  @override
  State<MainNavigationWrapper> createState() => _MainNavigationWrapperState();
}

class _MainNavigationWrapperState extends State<MainNavigationWrapper> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const DashboardScreen(),
    const PoliciesScreen(),
    const ClaimsScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        elevation: 10,
        backgroundColor: Colors.white,
        selectedItemColor: AppTheme.primaryBlue,
        unselectedItemColor: AppTheme.textGrey,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(
              icon: Icon(LucideIcons.layoutGrid), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(LucideIcons.shield), label: 'Policies'),
          BottomNavigationBarItem(
              icon: Icon(LucideIcons.fileText), label: 'Claims'),
          BottomNavigationBarItem(
              icon: Icon(LucideIcons.user), label: 'Profile'),
        ],
      ),
    );
  }
}
