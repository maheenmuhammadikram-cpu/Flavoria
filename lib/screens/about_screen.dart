import 'package:flutter/material.dart';

const Color aboutBurgundy = Color(0xFF651D32);
const Color aboutGold = Color(0xFFD6A65D);
const Color aboutIvory = Color(0xFFF8F0E5);
const Color aboutCocoa = Color(0xFF49332F);

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  Widget _buildFeature({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Card(
      color: Colors.white,
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(14),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: aboutIvory,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: aboutBurgundy,
            size: 28,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: aboutBurgundy,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(
            description,
            style: const TextStyle(
              color: aboutCocoa,
              height: 1.4,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: aboutIvory,
      appBar: AppBar(
        title: const Text(
          'ABOUT FLAVORIA',
          style: TextStyle(
            color: aboutIvory,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        backgroundColor: aboutBurgundy,
        iconTheme: const IconThemeData(
          color: aboutIvory,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Brand Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 35,
              ),
              decoration: BoxDecoration(
                color: aboutBurgundy,
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: aboutBurgundy.withValues(alpha: 0.18),
                    blurRadius: 12,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: const Column(
                children: [
                  Text(
                    'FLAVORIA',
                    style: TextStyle(
                      color: aboutIvory,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 3,
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    'Where Every Bite\nBecomes a Masterpiece.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: aboutGold,
                      fontSize: 17,
                      fontStyle: FontStyle.italic,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // About Section
            const Text(
              'About the App',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: aboutBurgundy,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'FLAVORIA is a food ordering mobile application '
              'designed to make discovering and ordering delicious '
              'food simple and convenient. It provides users with '
              'an attractive and user-friendly interface to explore '
              'food items, manage favorites, add meals to the cart, '
              'and choose delivery and payment options.',
              style: TextStyle(
                color: aboutCocoa,
                fontSize: 15,
                height: 1.7,
              ),
            ),

            const SizedBox(height: 28),

            // Features Section
            const Text(
              'App Features',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: aboutBurgundy,
              ),
            ),

            const SizedBox(height: 15),

            _buildFeature(
              icon: Icons.fastfood_rounded,
              title: 'Explore Food Menu',
              description:
                  'Browse a variety of delicious food items.',
            ),

            _buildFeature(
              icon: Icons.favorite_rounded,
              title: 'Favorites',
              description:
                  'Save your favorite meals for easy access.',
            ),

            _buildFeature(
              icon: Icons.shopping_cart_rounded,
              title: 'Shopping Cart',
              description:
                  'Add food items and manage your cart.',
            ),

            _buildFeature(
              icon: Icons.location_on_rounded,
              title: 'Delivery Address',
              description:
                  'Enter your delivery information.',
            ),

            _buildFeature(
              icon: Icons.payment_rounded,
              title: 'Payment Methods',
              description:
                  'Choose your preferred payment option.',
            ),

            _buildFeature(
              icon: Icons.person_rounded,
              title: 'User Profile',
              description:
                  'Access your profile and app settings.',
            ),

            const SizedBox(height: 20),

            // App Version
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: aboutGold.withValues(alpha: 0.5),
                ),
              ),
              child: const Column(
                children: [
                  Text(
                    'Version 1.0.0',
                    style: TextStyle(
                      color: aboutBurgundy,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Developed using Flutter',
                    style: TextStyle(
                      color: aboutCocoa,
                      fontSize: 14,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '© 2026 FLAVORIA',
                    style: TextStyle(
                      color: aboutGold,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}