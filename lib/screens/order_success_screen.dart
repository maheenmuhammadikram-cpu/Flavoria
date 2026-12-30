
import 'package:flutter/material.dart';

import '../cart_manager.dart';
import 'home_screen.dart';

class OrderSuccessScreen extends StatelessWidget {
  final String customerName;
  final int totalAmount;
  final String orderId;
  final String paymentMethod;

  const OrderSuccessScreen({
    super.key,
    required this.customerName,
    required this.totalAmount,
    required this.orderId,
    required this.paymentMethod,
  });

  static const Color burgundy = Color(0xFF651D32);
  static const Color gold = Color(0xFFD6A65D);
  static const Color ivory = Color(0xFFF8F0E5);
  static const Color cocoa = Color(0xFF49332F);

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: ivory,
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(25),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 130,
                    width: 130,
                    decoration: BoxDecoration(
                      color: gold.withValues(alpha: 0.18),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check_circle,
                      size: 90,
                      color: burgundy,
                    ),
                  ),

                  const SizedBox(height: 30),

                  const Text(
                    'Order Placed!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: burgundy,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    'Thank you, $customerName!',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: cocoa,
                    ),
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'Your delicious order has been received. '
                    'We are getting it ready for you!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.6,
                      color: cocoa,
                    ),
                  ),

                  const SizedBox(height: 30),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: gold.withValues(alpha: 0.5),
                      ),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'ORDER SUMMARY',
                          style: TextStyle(
                            fontSize: 14,
                            letterSpacing: 2,
                            fontWeight: FontWeight.bold,
                            color: burgundy,
                          ),
                        ),

                        const SizedBox(height: 18),
                        const Divider(),
                        const SizedBox(height: 12),

                        _summaryRow(
                          'Order ID',
                          orderId,
                        ),

                        const SizedBox(height: 15),

                        _summaryRow(
                          'Payment Method',
                          paymentMethod,
                        ),

                        const SizedBox(height: 15),

                        _summaryRow(
                          'Order Status',
                          'Confirmed',
                        ),

                        const SizedBox(height: 15),
                        const Divider(),
                        const SizedBox(height: 12),

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Total Amount',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: burgundy,
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              'Rs. $totalAmount',
                              style: const TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.bold,
                                color: burgundy,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 35),

                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: burgundy,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      onPressed: () {
                        CartManager.instance.clearCart();

                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const HomeScreen(),
                          ),
                          (route) => false,
                        );
                      },
                      child: const Text(
                        'Back to Home',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  static Widget _summaryRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(color: cocoa),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: cocoa,
            ),
          ),
        ),
      ],
    );
  }
}
