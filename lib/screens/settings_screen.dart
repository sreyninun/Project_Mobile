import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../config/app_colors.dart';
import '../providers/theme_provider.dart';
import '../providers/user_provider.dart';
import 'edit_profile_screen.dart';
import 'change_password_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _geolocationEnabled = false;
  String _selectedCurrency = 'USD';
  String _selectedLanguage = 'English';

  void _navigateTo(Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final userProvider = Provider.of<UserProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ================= ACCOUNT =================
            _buildSettingsSection("Account", [
              _buildSettingsTile(
                Icons.person_outline,
                "Edit Profile",
                "Update your personal information",
                () => _navigateTo(
                  EditProfileScreen(
                    username: userProvider.username,
                    email: userProvider.email,
                  ),
                ),
              ),
              _buildSettingsTile(
                Icons.lock_outline,
                "Change Password",
                "Update your password",
                () => _navigateTo(const ChangePasswordScreen()),
              ),
              _buildSettingsTile(
                Icons.verified_user_outlined,
                "Two-Factor Authentication",
                "Add extra security to your account",
                () {},
              ),
            ]),

            // ================= PREFERENCES =================
            _buildSettingsSection("Preferences", [
              _buildToggleTile(
                Icons.notifications_outlined,
                "Notifications",
                "Receive push notifications",
                _notificationsEnabled,
                (value) => setState(() => _notificationsEnabled = value),
              ),
              _buildToggleTile(
                Icons.dark_mode_outlined,
                "Dark Mode",
                "Use dark theme",
                themeProvider.isDarkMode,
                (value) => themeProvider.toggleTheme(value),
              ),
              _buildToggleTile(
                Icons.location_on_outlined,
                "Geolocation",
                "Allow location access",
                _geolocationEnabled,
                (value) => setState(() => _geolocationEnabled = value),
              ),
            ]),

            // ================= GENERAL =================
            _buildSettingsSection("General", [
              _buildDropdownTile(
                Icons.currency_exchange_outlined,
                "Currency",
                _selectedCurrency,
                ['USD', 'EUR', 'GBP', 'KHR'],
                (value) => setState(() => _selectedCurrency = value!),
              ),
              _buildDropdownTile(
                Icons.language_outlined,
                "Language",
                _selectedLanguage,
                ['English', 'Khmer'],
                (value) => setState(() => _selectedLanguage = value!),
              ),
            ]),

            // ================= SUPPORT =================
            _buildSettingsSection("Support", [
              _buildSettingsTile(
                Icons.help_outline,
                "Help & Support",
                "Get help and answers",
                () => Navigator.pushNamed(context, '/help-center'),
              ),
              _buildSettingsTile(
                Icons.info_outline,
                "About App",
                "Version 1.0.0",
                () {},
              ),
              _buildSettingsTile(
                Icons.rate_review_outlined,
                "Rate App",
                "Share your feedback",
                () {},
              ),
            ]),

            // ================= DANGER ZONE =================
            _buildSettingsSection("Danger Zone", [
              _buildSettingsTile(
                Icons.logout,
                "Logout",
                "Sign out from your account",
                () => _showLogoutDialog(),
              ),
              _buildSettingsTile(
                Icons.delete_outline,
                "Delete Account",
                "Permanently delete your account",
                () => _showDeleteAccountDialog(),
                isDanger: true,
              ),
            ]),

            const SizedBox(height: 30),
            Text(
              "App Version 1.0.0",
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // ================= SECTION =================
  Widget _buildSettingsSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 10),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
            ),
          ),
        ),
        ...children,
      ],
    );
  }

  // ================= NORMAL TILE ← GestureDetector =================
  Widget _buildSettingsTile(
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap, {
    bool isDanger = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Icon(
                icon,
                color: isDanger ? AppColors.errorColor : AppColors.primaryColor,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: isDanger
                            ? AppColors.errorColor
                            : AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: isDanger ? AppColors.errorColor : Colors.grey,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= TOGGLE TILE =================
  Widget _buildToggleTile(
    IconData icon,
    String title,
    String subtitle,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primaryColor),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                ],
              ),
            ),
            Switch(value: value, onChanged: onChanged),
          ],
        ),
      ),
    );
  }

  // ================= DROPDOWN TILE =================
  Widget _buildDropdownTile(
    IconData icon,
    String title,
    String value,
    List<String> items,
    ValueChanged<String?> onChanged,
  ) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primaryColor),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
            ),
            DropdownButton<String>(
              value: value,
              underline: const SizedBox(),
              items: items
                  .map(
                    (item) => DropdownMenuItem(value: item, child: Text(item)),
                  )
                  .toList(),
              onChanged: onChanged,
            ),
          ],
        ),
      ),
    );
  }

  // ================= LOGOUT DIALOG =================
  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Logout"),
        content: const Text("Are you sure you want to logout?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/login');
            },
            child: const Text("Logout", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  // ================= DELETE ACCOUNT DIALOG =================
  void _showDeleteAccountDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete Account"),
        content: const Text(
          "Are you sure you want to permanently delete your account?",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Account deletion requested")),
              );
            },
            child: const Text("Delete", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
