import 'package:flutter/material.dart';

import '../providers/theme_provider.dart';
import '../services/user_service.dart';
import '../widgets/constants.dart';
import '../widgets/custom_dialogs.dart';

class SettingsScreen extends StatelessWidget {
  final String userName;
  final ThemeProvider themeProvider;

  const SettingsScreen({
    super.key,
    required this.userName,
    required this.themeProvider,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: themeProvider,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Settings'),
            backgroundColor: FB_PRIMARY,
          ),
          body: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Card(
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: FB_LIGHT_PRIMARY,
                    child: Icon(Icons.person, color: FB_DARK_PRIMARY),
                  ),
                  title: Text(userName),
                  subtitle: const Text('Account preferences'),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Appearance',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Card(
                child: SwitchListTile(
                  title: const Text('Dark mode'),
                  subtitle: Text(
                    themeProvider.isDarkMode ? 'Dark theme' : 'Light theme',
                  ),
                  secondary: Icon(
                    themeProvider.isDarkMode
                        ? Icons.dark_mode_outlined
                        : Icons.light_mode_outlined,
                  ),
                  value: themeProvider.isDarkMode,
                  onChanged: (isDarkMode) {
                    themeProvider.setThemeMode(
                      isDarkMode ? ThemeMode.dark : ThemeMode.light,
                    );
                  },
                ),
              ),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton.icon(
                  icon: const Icon(Icons.logout),
                  label: const Text('Log Out'),
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () async {
                    customOptionDialog(
                      context,
                      title: 'Log Out',
                      content: 'Are you sure you want to log out?',
                      onYes: () async {
                        await UserService().signOut();
                        if (!context.mounted) return;
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          '/login',
                          (route) => false,
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}