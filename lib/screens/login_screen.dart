
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

const Color loginBurgundy = Color(0xFF651D32);
const Color loginGold = Color(0xFFD6A65D);
const Color loginIvory = Color(0xFFF8F0E5);
const Color loginCocoa = Color(0xFF49332F);

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController =
      TextEditingController();

  final TextEditingController _emailController =
      TextEditingController();

  final TextEditingController _passwordController =
      TextEditingController();

  bool isLogin = true;
  bool obscurePassword = true;
  bool isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      final prefs = await SharedPreferences.getInstance();

      final email = _emailController.text.trim().toLowerCase();
      final password = _passwordController.text;

      String name;

      if (!isLogin) {
        name = _nameController.text.trim();

        // Save local demo account details.
        await prefs.setString('accountName', name);
        await prefs.setString('accountEmail', email);
        await prefs.setString('accountPassword', password);
      } else {
        final savedEmail =
            prefs.getString('accountEmail') ?? '';

        final savedPassword =
            prefs.getString('accountPassword') ?? '';

        final savedName =
            prefs.getString('accountName') ?? '';

        if (email != savedEmail ||
            password != savedPassword ||
            savedName.isEmpty) {
          if (!mounted) return;

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Account not found or incorrect details. Please sign up first.',
              ),
              backgroundColor: loginBurgundy,
            ),
          );

          setState(() {
            isLoading = false;
          });

          return;
        }

        name = savedName;
      }

      if (!mounted) return;

      Navigator.pop(context, <String, String>{
        'name': name,
        'email': email,
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Something went wrong. Please try again.'),
        ),
      );

      setState(() {
        isLoading = false;
      });
    }
  }

  Widget _buildTextField({
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    bool isPassword = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: isPassword && obscurePassword,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Please enter $label';
        }

        if (label == 'Email') {
          if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
              .hasMatch(value.trim())) {
            return 'Please enter a valid email';
          }
        }

        if (isPassword && value.length < 6) {
          return 'Password must be at least 6 characters';
        }

        if (label == 'Full Name' &&
            value.trim().split(RegExp(r'\s+')).length < 2) {
          return 'Please enter your full name';
        }

        return null;
      },
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(
          icon,
          color: loginBurgundy,
        ),
        suffixIcon: isPassword
            ? IconButton(
                icon: Icon(
                  obscurePassword
                      ? Icons.visibility_off_rounded
                      : Icons.visibility_rounded,
                  color: loginBurgundy,
                ),
                onPressed: () {
                  setState(() {
                    obscurePassword = !obscurePassword;
                  });
                },
              )
            : null,
        filled: true,
        fillColor: Colors.white,
        labelStyle: const TextStyle(
          color: loginCocoa,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: loginGold.withValues(alpha: 0.5),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: loginBurgundy,
            width: 1.5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: Colors.red,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: loginIvory,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 35),
              const Text(
                'FLAVORIA',
                style: TextStyle(
                  color: loginBurgundy,
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 4,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                height: 3,
                width: 65,
                decoration: BoxDecoration(
                  color: loginGold,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 35),
              Text(
                isLogin ? 'Welcome Back!' : 'Create Account',
                style: const TextStyle(
                  color: loginBurgundy,
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                isLogin
                    ? 'Login to continue your food journey.'
                    : 'Join FLAVORIA and enjoy your experience.',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: loginCocoa,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 30),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: loginBurgundy.withValues(alpha: 0.08),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      if (!isLogin) ...[
                        _buildTextField(
                          label: 'Full Name',
                          hint: 'Enter your full name',
                          icon: Icons.person_outline_rounded,
                          controller: _nameController,
                        ),
                        const SizedBox(height: 18),
                      ],
                      _buildTextField(
                        label: 'Email',
                        hint: 'Enter your email address',
                        icon: Icons.email_outlined,
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 18),
                      _buildTextField(
                        label: 'Password',
                        hint: 'Enter your password',
                        icon: Icons.lock_outline_rounded,
                        controller: _passwordController,
                        isPassword: true,
                      ),
                      if (isLogin) ...[
                        const SizedBox(height: 8),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Password recovery will be added later.',
                                  ),
                                ),
                              );
                            },
                            child: const Text(
                              'Forgot Password?',
                              style: TextStyle(
                                color: loginBurgundy,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: 18),
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: isLoading ? null : _submitForm,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: loginBurgundy,
                            foregroundColor: loginIvory,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            elevation: 2,
                          ),
                          child: isLoading
                              ? const SizedBox(
                                  height: 22,
                                  width: 22,
                                  child: CircularProgressIndicator(
                                    color: loginIvory,
                                    strokeWidth: 2,
                                  ),
                                )
                              : Text(
                                  isLogin ? 'LOGIN' : 'SIGN UP',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1.5,
                                  ),
                                ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            isLogin
                                ? "Don't have an account?"
                                : 'Already have an account?',
                            style: const TextStyle(
                              color: loginCocoa,
                              fontSize: 13,
                            ),
                          ),
                          TextButton(
                            onPressed: isLoading
                                ? null
                                : () {
                                    setState(() {
                                      isLogin = !isLogin;
                                      obscurePassword = true;
                                      _formKey.currentState?.reset();
                                    });
                                  },
                            child: Text(
                              isLogin ? 'Sign Up' : 'Login',
                              style: const TextStyle(
                                color: loginBurgundy,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 25),
              const Text(
                '© 2026 FLAVORIA',
                style: TextStyle(
                  color: loginCocoa,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
