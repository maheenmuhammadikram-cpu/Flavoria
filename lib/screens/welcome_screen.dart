
import 'package:flutter/material.dart';
import 'home_screen.dart';

const Color luxuryBurgundy = Color(0xFF651D32);
const Color luxuryGold = Color(0xFFD6A65D);
const Color luxuryIvory = Color(0xFFF8F0E5);
const Color luxuryCocoa = Color(0xFF3B2525);

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: luxuryIvory,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 650,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 22,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // LUXURY F MONOGRAM
                    Container(
                      width: 92,
                      height: 92,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: luxuryBurgundy,
                        border: Border.all(
                          color: luxuryGold,
                          width: 2.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: luxuryBurgundy.withValues(alpha: 0.15),
                            blurRadius: 18,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Text(
                          'F',
                          style: TextStyle(
                            fontFamily: 'Georgia',
                            fontSize: 54,
                            fontStyle: FontStyle.italic,
                            color: luxuryGold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    // BRAND NAME
                    const Text(
                      'FLAVORIA',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Georgia',
                        fontSize: 36,
                        letterSpacing: 5,
                        fontWeight: FontWeight.bold,
                        color: luxuryBurgundy,
                      ),
                    ),

                    const SizedBox(height: 9),

                    // LUXURY TAGLINE
                    const Text(
                      'A SIGNATURE DINING EXPERIENCE',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 11,
                        letterSpacing: 2.5,
                        color: luxuryCocoa,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 25),

                    // PREMIUM FOOD IMAGE
                    ClipRRect(
                      borderRadius: BorderRadius.circular(22),
                      child: SizedBox(
                        width: double.infinity,
                        height: 260,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Image.network(
                              'https://images.unsplash.com/photo-1546549032-9571cd6b27df?auto=format&fit=crop&w=1200&q=85',
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: luxuryBurgundy,
                                  child: const Center(
                                    child: Icon(
                                      Icons.restaurant_rounded,
                                      color: luxuryGold,
                                      size: 90,
                                    ),
                                  ),
                                );
                              },
                            ),

                            // IMAGE OVERLAY
                            Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    luxuryBurgundy.withValues(alpha: 0.85),
                                  ],
                                ),
                              ),
                            ),

                            // IMAGE TEXT
                            const Positioned(
                              left: 22,
                              bottom: 22,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'CRAFTED TO DELIGHT',
                                    style: TextStyle(
                                      color: luxuryGold,
                                      fontSize: 11,
                                      letterSpacing: 2.5,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    'An Art of Fine Dining',
                                    style: TextStyle(
                                      color: luxuryIvory,
                                      fontFamily: 'Georgia',
                                      fontSize: 23,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 28),

                    // MAIN HEADING
                    const Text(
                      'A Taste Worth\nRemembering.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Georgia',
                        fontSize: 30,
                        height: 1.35,
                        fontWeight: FontWeight.bold,
                        color: luxuryBurgundy,
                      ),
                    ),

                    const SizedBox(height: 13),

                    // DESCRIPTION
                    const Text(
                      'Discover exquisite flavors, beautifully '
                      'crafted dishes, and an unforgettable '
                      'dining experience made just for you.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.8,
                        color: Color(0xFF806B60),
                      ),
                    ),

                    const SizedBox(height: 27),

                    // GET STARTED BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 58,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const HomeScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: luxuryBurgundy,
                          foregroundColor: luxuryIvory,
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                            side: const BorderSide(
                              color: luxuryGold,
                              width: 1.5,
                            ),
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'GET STARTED',
                              style: TextStyle(
                                fontSize: 14,
                                letterSpacing: 2.5,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 12),
                            Icon(
                              Icons.arrow_forward_rounded,
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 23),

                    // LUXURY FOOTER
                    const Text(
                      'GOOD TASTE. BEAUTIFULLY SERVED.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 10,
                        letterSpacing: 2,
                        color: Color(0xFF9A8175),
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
