
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

const Color paymentBurgundy = Color(0xFF651D32);
const Color paymentGold = Color(0xFFD6A65D);
const Color paymentIvory = Color(0xFFF8F0E5);
const Color paymentCocoa = Color(0xFF49332F);

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});

  @override
  State<PaymentMethodsScreen> createState() =>
      _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState
    extends State<PaymentMethodsScreen> {
  static const String _paymentKey = 'selectedPaymentMethod';

  String selectedPayment = 'Cash on Delivery';
  bool isLoading = true;
  bool isSaving = false;

  final List<Map<String, dynamic>> paymentOptions = [
    {
      'title': 'Cash on Delivery',
      'subtitle': 'Pay when your food arrives',
      'icon': Icons.money_rounded,
    },
    {
      'title': 'Credit / Debit Card',
      'subtitle': 'Card payment option',
      'icon': Icons.credit_card_rounded,
    },
    {
      'title': 'JazzCash',
      'subtitle': 'Pay using JazzCash',
      'icon': Icons.account_balance_wallet_rounded,
    },
    {
      'title': 'Easypaisa',
      'subtitle': 'Pay using Easypaisa',
      'icon': Icons.wallet_rounded,
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadPaymentMethod();
  }

  Future<void> _loadPaymentMethod() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedPayment = prefs.getString(_paymentKey);

      if (!mounted) return;

      setState(() {
        if (paymentOptions.any(
          (option) => option['title'] == savedPayment,
        )) {
          selectedPayment = savedPayment!;
        }
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => isLoading = false);
    }
  }

  Future<void> _savePaymentMethod() async {
    if (isSaving) return;

    setState(() => isSaving = true);

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_paymentKey, selectedPayment);

      if (!mounted) return;
      Navigator.pop(context, selectedPayment);
    } catch (e) {
      if (!mounted) return;

      setState(() => isSaving = false);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not save payment method.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: paymentIvory,
      appBar: AppBar(
        title: const Text(
          'PAYMENT METHODS',
          style: TextStyle(
            color: paymentIvory,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        backgroundColor: paymentBurgundy,
        iconTheme: const IconThemeData(color: paymentIvory),
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: paymentBurgundy,
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Choose Payment Method',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      color: paymentBurgundy,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Select how you would like to pay for your order.',
                    style: TextStyle(
                      color: paymentCocoa,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 25),

                  RadioGroup<String>(
                    groupValue: selectedPayment,
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => selectedPayment = value);
                      }
                    },
                    child: Column(
                      children: paymentOptions.map((option) {
                        final String title = option['title'] as String;
                        final bool isSelected = selectedPayment == title;

                        return Card(
                          color: Colors.white,
                          elevation: 2,
                          margin: const EdgeInsets.only(bottom: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                            side: BorderSide(
                              color: isSelected
                                  ? paymentGold
                                  : Colors.transparent,
                              width: 2,
                            ),
                          ),
                          child: RadioListTile<String>(
                            value: title,
                            activeColor: paymentBurgundy,
                            title: Text(
                              title,
                              style: const TextStyle(
                                color: paymentBurgundy,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              option['subtitle'] as String,
                              style: const TextStyle(
                                color: paymentCocoa,
                                fontSize: 13,
                              ),
                            ),
                            secondary: Icon(
                              option['icon'] as IconData,
                              color: paymentGold,
                              size: 30,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),

                  const SizedBox(height: 25),

                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: paymentGold.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.lock_rounded,
                          color: paymentBurgundy,
                          size: 28,
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Your payment information is kept safe.',
                            style: TextStyle(
                              color: paymentCocoa,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: isSaving ? null : _savePaymentMethod,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: paymentBurgundy,
                        foregroundColor: paymentIvory,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: isSaving
                          ? const SizedBox(
                              height: 22,
                              width: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: paymentIvory,
                              ),
                            )
                          : const Text(
                              'SAVE PAYMENT METHOD',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
