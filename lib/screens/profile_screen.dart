
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'login_screen.dart';
import 'my_orders_screen.dart';
import 'delivery_address_screen.dart';
import 'payment_methods_screen.dart';
import 'settings_screen.dart';
import 'about_screen.dart';

const Color profileBurgundy = Color(0xFF651D32);
const Color profileGold = Color(0xFFD6A65D);
const Color profileIvory = Color(0xFFF8F0E5);
const Color profileCocoa = Color(0xFF49332F);

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String userName = 'Guest User';
  String userEmail = '';

  bool isLoggedIn = false;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSession();
  }

  // LOAD SAVED SESSION
  Future<void> _loadSession() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      final savedLogin = prefs.getBool('isLoggedIn') ?? false;
      final savedName = prefs.getString('userName') ?? 'Guest User';
      final savedEmail = prefs.getString('userEmail') ?? '';

      debugPrint('========== SESSION LOADING ==========');
      debugPrint('LOADED LOGIN: $savedLogin');
      debugPrint('LOADED NAME: $savedName');
      debugPrint('LOADED EMAIL: $savedEmail');
      debugPrint('=====================================');

      if (!mounted) return;

      setState(() {
        isLoggedIn = savedLogin;
        userName = savedLogin ? savedName : 'Guest User';
        userEmail = savedLogin ? savedEmail : '';
        isLoading = false;
      });
    } catch (e) {
      debugPrint('SESSION LOAD ERROR: $e');

      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  // SAVE LOGIN SESSION
  Future<void> _saveSession(String name, String email) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      await prefs.setBool('isLoggedIn', true);
      await prefs.setString('userName', name);
      await prefs.setString('userEmail', email);

      debugPrint('========== SESSION SAVING ==========');
      debugPrint('SAVED LOGIN: ${prefs.getBool('isLoggedIn')}');
      debugPrint('SAVED NAME: ${prefs.getString('userName')}');
      debugPrint('SAVED EMAIL: ${prefs.getString('userEmail')}');
      debugPrint('=====================================');
    } catch (e) {
      debugPrint('SESSION SAVE ERROR: $e');
      rethrow;
    }
  }

  // CLEAR ACTIVE LOGIN SESSION
  // Registered account details remain saved.
  Future<void> _clearSession() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool('isLoggedIn', false);
    await prefs.remove('userName');
    await prefs.remove('userEmail');

    debugPrint('ACTIVE LOGIN SESSION CLEARED');
    debugPrint('REGISTERED ACCOUNT PRESERVED');
  }

  // SHOW MESSAGE
  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: profileBurgundy,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // OPEN LOGIN SCREEN
  Future<void> _openLogin() async {
    final result = await Navigator.push<Map<String, String>>(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginScreen(),
      ),
    );

    if (!mounted || result == null) return;

    final name = result['name'] ?? '';
    final email = result['email'] ?? '';

    if (name.trim().isEmpty || email.trim().isEmpty) {
      _showMessage('Invalid account details.');
      return;
    }

    try {
      await _saveSession(name, email);

      if (!mounted) return;

      setState(() {
        userName = name;
        userEmail = email;
        isLoggedIn = true;
      });

      _showMessage('Welcome to FLAVORIA!');
    } catch (e) {
      if (!mounted) return;
      _showMessage('Could not save login session.');
    }
  }

  // LOGOUT
  Future<void> _logout() async {
    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: profileIvory,
          title: const Text(
            'Logout',
            style: TextStyle(
              color: profileBurgundy,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: const Text(
            'Are you sure you want to logout?',
            style: TextStyle(color: profileCocoa),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text(
                'CANCEL',
                style: TextStyle(color: profileCocoa),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: profileBurgundy,
                foregroundColor: profileIvory,
              ),
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text('LOGOUT'),
            ),
          ],
        );
      },
    );

    if (shouldLogout != true) return;

    try {
      await _clearSession();

      if (!mounted) return;

      setState(() {
        userName = 'Guest User';
        userEmail = '';
        isLoggedIn = false;
      });

      _showMessage('You have been logged out.');
    } catch (e) {
      if (!mounted) return;
      _showMessage('Could not logout. Please try again.');
    }
  }

  // OPEN OTHER SCREENS
  void _openScreen(Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => screen,
      ),
    );
  }

  // PROFILE MENU ITEM
  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Card(
      color: Colors.white,
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 7,
        ),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: profileIvory,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: profileBurgundy,
            size: 24,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: profileCocoa,
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios_rounded,
          color: profileGold,
          size: 17,
        ),
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: profileIvory,
      appBar: AppBar(
        title: const Text(
          'MY PROFILE',
          style: TextStyle(
            color: profileIvory,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        backgroundColor: profileBurgundy,
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: profileBurgundy,
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // PROFILE HEADER
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      vertical: 28,
                    ),
                    decoration: BoxDecoration(
                      color: profileBurgundy,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        const CircleAvatar(
                          radius: 48,
                          backgroundColor: profileIvory,
                          child: Icon(
                            Icons.person_rounded,
                            size: 55,
                            color: profileBurgundy,
                          ),
                        ),
                        const SizedBox(height: 15),
                        Text(
                          userName,
                          style: const TextStyle(
                            color: profileIvory,
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (userEmail.isNotEmpty) ...[
                          const SizedBox(height: 6),
                          Text(
                            userEmail,
                            style: TextStyle(
                              color: profileIvory.withValues(alpha: 0.8),
                              fontSize: 13,
                            ),
                          ),
                        ],
                        const SizedBox(height: 6),
                        Text(
                          'Welcome to FLAVORIA',
                          style: TextStyle(
                            color: profileIvory.withValues(alpha: 0.8),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  // LOGIN BUTTON
                  if (!isLoggedIn)
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _openLogin,
                        icon: const Icon(Icons.login_rounded),
                        label: const Text(
                          'LOGIN / SIGN UP',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: profileGold,
                          foregroundColor: profileBurgundy,
                          padding: const EdgeInsets.symmetric(
                            vertical: 15,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                      ),
                    ),

                  if (!isLoggedIn)
                    const SizedBox(height: 20),

                  // MY ORDERS
                  _buildMenuItem(
                    icon: Icons.receipt_long_rounded,
                    title: 'My Orders',
                    onTap: () => _openScreen(
                      const MyOrdersScreen(),
                    ),
                  ),

                  // DELIVERY ADDRESS
                  _buildMenuItem(
                    icon: Icons.location_on_rounded,
                    title: 'Delivery Address',
                    onTap: () => _openScreen(
                      const DeliveryAddressScreen(),
                    ),
                  ),

                  // PAYMENT METHODS
                  _buildMenuItem(
                    icon: Icons.payment_rounded,
                    title: 'Payment Methods',
                    onTap: () => _openScreen(
                      const PaymentMethodsScreen(),
                    ),
                  ),

                  // SETTINGS
                  _buildMenuItem(
                    icon: Icons.settings_rounded,
                    title: 'Settings',
                    onTap: () => _openScreen(
                      const SettingsScreen(),
                    ),
                  ),

                  // ABOUT
                  _buildMenuItem(
                    icon: Icons.info_outline_rounded,
                    title: 'About FLAVORIA',
                    onTap: () => _openScreen(
                      const AboutScreen(),
                    ),
                  ),

                  const SizedBox(height: 15),

                  // LOGOUT BUTTON
                  if (isLoggedIn)
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _logout,
                        icon: const Icon(Icons.logout_rounded),
                        label: const Text(
                          'LOGOUT',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: profileBurgundy,
                          foregroundColor: profileIvory,
                          padding: const EdgeInsets.symmetric(
                            vertical: 15,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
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
}
