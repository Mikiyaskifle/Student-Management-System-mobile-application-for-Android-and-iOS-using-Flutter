import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:student_management_system/core/theme/app_theme.dart';
import 'package:student_management_system/presentation/providers/app_providers.dart';
import 'package:student_management_system/features/shared/presentation/widgets/app_card.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appState = ref.watch(appStateProvider);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // App Settings
            Text(
              'App Settings',
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            
            AppCard(
              child: Column(
                children: [
                  // Theme
                  _buildSettingItem(
                    context,
                    icon: Icons.dark_mode_outlined,
                    title: 'Theme',
                    subtitle: 'Change app theme',
                    trailing: Switch(
                      value: appState.isDarkMode,
                      onChanged: (value) {
                        ref.read(appStateProvider.notifier).toggleTheme();
                      },
                      activeColor: AppTheme.primaryColor,
                    ),
                    onTap: () {},
                  ),
                  const Divider(),
                  
                  // Language
                  _buildSettingItem(
                    context,
                    icon: Icons.language_outlined,
                    title: 'Language',
                    subtitle: 'English (US)',
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => _showLanguageDialog(context, ref),
                  ),
                  const Divider(),
                  
                  // Notifications
                  _buildSettingItem(
                    context,
                    icon: Icons.notifications_outlined,
                    title: 'Notifications',
                    subtitle: 'Manage notifications',
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                  const Divider(),
                  
                  // Biometric Authentication
                  _buildSettingItem(
                    context,
                    icon: Icons.fingerprint_outlined,
                    title: 'Biometric Login',
                    subtitle: 'Use fingerprint or face ID',
                    trailing: Switch(
                      value: appState.isBiometricEnabled,
                      onChanged: (value) {
                        ref.read(appStateProvider.notifier).toggleBiometric();
                      },
                      activeColor: AppTheme.primaryColor,
                    ),
                    onTap: () {},
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            // Privacy & Security
            Text(
              'Privacy & Security',
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            
            AppCard(
              child: Column(
                children: [
                  // Privacy Policy
                  _buildSettingItem(
                    context,
                    icon: Icons.privacy_tip_outlined,
                    title: 'Privacy Policy',
                    subtitle: 'View our privacy policy',
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                  const Divider(),
                  
                  // Terms of Service
                  _buildSettingItem(
                    context,
                    icon: Icons.description_outlined,
                    title: 'Terms of Service',
                    subtitle: 'View terms and conditions',
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                  const Divider(),
                  
                  // Data Export
                  _buildSettingItem(
                    context,
                    icon: Icons.download_outlined,
                    title: 'Export Data',
                    subtitle: 'Download your data',
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                  const Divider(),
                  
                  // Clear Cache
                  _buildSettingItem(
                    context,
                    icon: Icons.delete_outline,
                    title: 'Clear Cache',
                    subtitle: 'Free up storage space',
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => _showClearCacheDialog(context),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            // About
            Text(
              'About',
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            
            AppCard(
              child: Column(
                children: [
                  // App Version
                  _buildSettingItem(
                    context,
                    icon: Icons.info_outline,
                    title: 'App Version',
                    subtitle: 'Version 1.0.0 (Build 1)',
                    trailing: null,
                    onTap: () {},
                  ),
                  const Divider(),
                  
                  // Rate App
                  _buildSettingItem(
                    context,
                    icon: Icons.star_outline,
                    title: 'Rate App',
                    subtitle: 'Share your feedback',
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                  const Divider(),
                  
                  // Contact Support
                  _buildSettingItem(
                    context,
                    icon: Icons.support_agent_outlined,
                    title: 'Contact Support',
                    subtitle: 'Get help and support',
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                  const Divider(),
                  
                  // Open Source Licenses
                  _buildSettingItem(
                    context,
                    icon: Icons.code_outlined,
                    title: 'Open Source Licenses',
                    subtitle: 'View third-party licenses',
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            
            // Logout Button
            Center(
              child: TextButton(
                onPressed: () => _showLogoutDialog(context, ref),
                child: Text(
                  'Logout',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.errorColor,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget? trailing,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        size: 24,
        color: AppTheme.primaryColor,
      ),
      title: Text(
        title,
        style: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
        ),
      ),
      trailing: trailing,
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
    );
  }

  Future<void> _showLanguageDialog(BuildContext context, WidgetRef ref) async {
    final languages = [
      {'code': 'en', 'name': 'English'},
      {'code': 'es', 'name': 'Español'},
      {'code': 'fr', 'name': 'Français'},
      {'code': 'ar', 'name': 'العربية'},
    ];

    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Select Language'),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: languages.length,
              itemBuilder: (context, index) {
                final language = languages[index];
                return ListTile(
                  title: Text(language['name']!),
                  trailing: language['code'] == ref.read(appStateProvider).currentLanguage
                      ? Icon(Icons.check, color: AppTheme.primaryColor)
                      : null,
                  onTap: () {
                    ref.read(appStateProvider.notifier).setLanguage(language['code']!);
                    Navigator.of(context).pop();
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }

  Future<void> _showClearCacheDialog(BuildContext context) async {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Clear Cache'),
          content: const Text('This will clear all cached data. This action cannot be undone.'),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                // TODO: Implement cache clearing
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Cache cleared successfully'),
                    backgroundColor: AppTheme.successColor,
                  ),
                );
              },
              child: const Text('Clear'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _showLogoutDialog(BuildContext context, WidgetRef ref) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Logout'),
          content: const Text('Are you sure you want to logout?'),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                Navigator.of(context).pop();
                await ref.read(authStateProvider.notifier).logout();
                context.go('/login');
              },
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );
  }
}