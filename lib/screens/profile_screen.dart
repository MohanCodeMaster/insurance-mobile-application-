import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Account Settings'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(LucideIcons.logOut, color: Colors.red),
            onPressed: () => Navigator.pushReplacementNamed(context, '/'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // User Profile Section
            Center(
              child: Column(
                children: [
                  Stack(
                    children: [
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border:
                              Border.all(color: AppTheme.primaryBlue, width: 2),
                          image: const DecorationImage(
                            image: NetworkImage(
                                'https://images.unsplash.com/photo-1599566150163-29194dcaad36?auto=format&fit=crop&q=80&w=200'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            color: AppTheme.primaryBlue,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(LucideIcons.camera,
                              color: Colors.white, size: 16),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Alex Thompson',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const Text(
                    'Premium Member since 2021',
                    style: TextStyle(color: AppTheme.textGrey, fontSize: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),

            // Settings Sections
            _settingsGroup('Personal Information', [
              _settingsTile(LucideIcons.user, 'My Profile', null),
              _settingsTile(
                  LucideIcons.shield, 'Insurance Number', 'ID: #4552-KL'),
              _settingsTile(
                  LucideIcons.mapPin, 'Address', '123 Business Way, NY'),
            ]),
            const SizedBox(height: 24),

            _settingsGroup('Security & Preferences', [
              _settingsTile(LucideIcons.lock, 'Change Password', null),
              _settingsTile(LucideIcons.bell, 'Notifications', 'Enabled'),
              _settingsTile(LucideIcons.fingerprint, 'Biometric Login', 'Off'),
            ]),
            const SizedBox(height: 24),

            _settingsGroup('Support', [
              _settingsTile(LucideIcons.helpCircle, 'Help Center', null),
              _settingsTile(LucideIcons.fileText, 'Privacy Policy', null),
              _settingsTile(LucideIcons.info, 'App Version', 'v1.4.2'),
            ]),
            const SizedBox(height: 40),

            TextButton(
              onPressed: () {},
              child: const Text(
                'Delete Account',
                style:
                    TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _settingsGroup(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 12),
          child: Text(
            title,
            style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppTheme.textGrey),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppTheme.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.grey.shade100),
          ),
          child: Column(
            children: children,
          ),
        ),
      ],
    );
  }

  Widget _settingsTile(IconData icon, String title, String? trailingText) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.primaryBlue, size: 20),
      title: Text(title,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailingText != null)
            Text(trailingText,
                style: const TextStyle(color: AppTheme.textGrey, fontSize: 13)),
          const SizedBox(width: 8),
          const Icon(LucideIcons.chevronRight,
              size: 16, color: AppTheme.textGrey),
        ],
      ),
      onTap: () {},
    );
  }
}
