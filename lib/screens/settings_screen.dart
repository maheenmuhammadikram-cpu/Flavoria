
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

const Color settingsBurgundy = Color(0xFF651D32);
const Color settingsGold = Color(0xFFD6A65D);
const Color settingsIvory = Color(0xFFF8F0E5);
const Color settingsCocoa = Color(0xFF49332F);

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notificationsEnabled = true;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      if (!mounted) return;

      setState(() {
        notificationsEnabled =
            prefs.getBool('notificationsEnabled') ?? true;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> _changeNotifications(bool value) async {
    setState(() {
      notificationsEnabled = value;
    });

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('notificationsEnabled', value);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not save notification preference.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: settingsIvory,
      appBar: AppBar(
        title: const Text(
          'SETTINGS',
          style: TextStyle(
            color: settingsIvory,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        backgroundColor: settingsBurgundy,
        iconTheme: const IconThemeData(
          color: settingsIvory,
        ),
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: settingsBurgundy,
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'App Preferences',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      color: settingsBurgundy,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Manage your application preferences.',
                    style: TextStyle(
                      color: settingsCocoa,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 25),
                  Card(
                    color: Colors.white,
                    elevation: 2,
                    margin: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: SwitchListTile(
                      secondary: const Icon(
                        Icons.notifications_active_rounded,
                        color: settingsBurgundy,
                        size: 28,
                      ),
                      title: const Text(
                        'Notifications',
                        style: TextStyle(
                          color: settingsCocoa,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        notificationsEnabled
                            ? 'Notifications preference is ON'
                            : 'Notifications preference is OFF',
                        style: const TextStyle(
                          color: settingsCocoa,
                          fontSize: 13,
                        ),
                      ),
                      value: notificationsEnabled,
                      activeThumbColor: settingsGold,
                      onChanged: _changeNotifications,
                    ),
                  ),
                  const SizedBox(height: 25),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: settingsGold.withValues(alpha: 0.5),
                      ),
                    ),
                    child: const Column(
                      children: [
                        Icon(
                          Icons.restaurant_menu_rounded,
                          color: settingsBurgundy,
                          size: 32,
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Application Information',
                          style: TextStyle(
                            color: settingsBurgundy,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'FLAVORIA Version 1.0.0',
                          style: TextStyle(
                            color: settingsCocoa,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
