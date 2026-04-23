//main_menu_page.dart
import 'package:flutter/material.dart';
import 'package:mehtabjaveed_sugar_app/pages/login_page.dart';
import 'profile_info_page.dart';
import 'medication_info_page.dart';
import 'account_settings_page.dart';
import 'support_page.dart';

/// MainMenuPage displays a list of settings options including Profile, Medication Info, etc.
class MainMenuPage extends StatelessWidget {
  const MainMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: ListView(
          children: [
            _buildMenuItem(
              context,
              icon: Icons.person,
              title: "Profile Info",
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProfileInfoPage()),
              ),
            ),
            _buildMenuItem(
              context,
              icon: Icons.medical_services,
              title: "Medication Info",
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const MedicationInfoPage()),
              ),
            ),
            _buildMenuItem(
              context,
              icon: Icons.settings,
              title: "Account Settings",
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AccountSettingsPage()),
              ),
            ),
            _buildMenuItem(
              context,
              icon: Icons.help_outline,
              title: "Support",
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SupportPage()),
              ),
            ),
            const SizedBox(height: 24),
            // Log Out option.
            _buildMenuItem(
              context,
              icon: Icons.logout,
              title: "Log Out",
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Helper method to build a menu item.
  Widget _buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Icon(icon, color: Colors.green),
        title: Text(title),
        onTap: onTap,
      ),
    );
  }
}


