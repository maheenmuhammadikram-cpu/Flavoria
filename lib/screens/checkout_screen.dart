
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../cart_manager.dart';
import '../models/order_model.dart';
import '../order_manager.dart';
import 'order_success_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final Color burgundy = const Color(0xFF651D32);
  final Color gold = const Color(0xFFD6A65D);
  final Color ivory = const Color(0xFFF8F0E5);
  final Color cocoa = const Color(0xFF49332F);

  static const String _paymentKey = 'selectedPaymentMethod';
  static const String _nameKey = 'deliveryName';
  static const String _phoneKey = 'deliveryPhone';
  static const String _addressKey = 'deliveryAddress';
  static const String _cityKey = 'deliveryCity';

  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController addressController = TextEditingController();

  final List<String> paymentOptions = [
    'Cash on Delivery',
    'Credit / Debit Card',
    'JazzCash',
    'Easypaisa',
  ];

  String paymentMethod = 'Cash on Delivery';
  bool isLoadingPayment = true;
  bool isPlacingOrder = false;

  @override
  void initState() {
    super.initState();
    _loadCheckoutData();
  }

  Future<void> _loadCheckoutData() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      final savedPayment = prefs.getString(_paymentKey);
      final savedName = prefs.getString(_nameKey) ?? '';
      final savedPhone = prefs.getString(_phoneKey) ?? '';
      final savedAddress = prefs.getString(_addressKey) ?? '';
      final savedCity = prefs.getString(_cityKey) ?? '';

      final completeAddress = [
        savedAddress.trim(),
        savedCity.trim(),
      ].where((part) => part.isNotEmpty).join(', ');

      // Dono screens ke card-payment labels ko compatible rakhein.
      String? normalizedPayment = savedPayment;

      if (savedPayment == 'Debit / Credit Card') {
        normalizedPayment = 'Credit / Debit Card';
      }

      if (!mounted) return;

      setState(() {
        if (nameController.text.trim().isEmpty) {
          nameController.text = savedName;
        }

        if (phoneController.text.trim().isEmpty) {
          phoneController.text = savedPhone;
        }

        if (addressController.text.trim().isEmpty) {
          addressController.text = completeAddress;
        }

        if (paymentOptions.contains(normalizedPayment)) {
          paymentMethod = normalizedPayment!;
        }

        isLoadingPayment = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoadingPayment = false;
      });
    }
  }

  Future<void> _savePaymentMethod() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_paymentKey, paymentMethod);
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    addressController.dispose();
    super.dispose();
  }

  Future<void> _placeOrder() async {
    if (isPlacingOrder) return;

    final cart = CartManager.instance;

    if (cart.items.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Your cart is empty!')),
      );
      return;
    }

    final name = nameController.text.trim();
    final phone = phoneController.text.trim();
    final address = addressController.text.trim();

    if (name.isEmpty || phone.isEmpty || address.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please complete all delivery details.'),
        ),
      );
      return;
    }

    setState(() => isPlacingOrder = true);

    try {
      await _savePaymentMethod();

      final orderItems = cart.items.map((item) {
        return OrderItem(
          name: item.food.name,
          category: item.food.category,
          description: item.food.description,
          imageUrl: item.food.imageUrl,
          price: item.food.price,
          quantity: item.quantity,
        );
      }).toList();

      final totalAmount = cart.totalPrice;

      final order = OrderModel(
        orderId: 'FL-${DateTime.now().millisecondsSinceEpoch}',
        customerName: name,
        phoneNumber: phone,
        deliveryAddress: address,
        paymentMethod: paymentMethod,
        items: orderItems,
        totalAmount: totalAmount,
        status: 'Confirmed',
        orderDate: DateTime.now(),
      );

      await OrderManager.instance.addOrder(order);

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => OrderSuccessScreen(
            customerName: name,
            totalAmount: totalAmount,
            orderId: order.orderId,
            paymentMethod: paymentMethod,
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not save your order. Please try again.'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => isPlacingOrder = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final cart = CartManager.instance;

    return Scaffold(
      backgroundColor: ivory,
      appBar: AppBar(
        backgroundColor: burgundy,
        foregroundColor: Colors.white,
        title: const Text(
          'Checkout',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: AnimatedBuilder(
        animation: cart,
        builder: (context, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Delivery Details',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF651D32),
                  ),
                ),
                const SizedBox(height: 16),

                _buildField(
                  controller: nameController,
                  label: 'Full Name',
                  hint: 'Enter your name',
                  icon: Icons.person_outline,
                ),
                const SizedBox(height: 14),

                _buildField(
                  controller: phoneController,
                  label: 'Phone Number',
                  hint: 'Enter your phone number',
                  icon: Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: 14),

                _buildField(
                  controller: addressController,
                  label: 'Delivery Address',
                  hint: 'Enter your complete address',
                  icon: Icons.location_on_outlined,
                  maxLines: 3,
                ),
                const SizedBox(height: 28),

                const Text(
                  'Payment Method',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF651D32),
                  ),
                ),
                const SizedBox(height: 12),

                if (isLoadingPayment)
                  const Center(
                    child: CircularProgressIndicator(
                      color: Color(0xFF651D32),
                    ),
                  )
                else
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: gold.withValues(alpha: 0.35),
                      ),
                    ),
                    child: RadioGroup<String>(
                      groupValue: paymentMethod,
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => paymentMethod = value);
                        }
                      },
                      child: Column(
                        children: [
                          _buildPaymentOption(
                            'Cash on Delivery',
                            'Pay when your order arrives',
                            Icons.payments_outlined,
                          ),
                          Divider(
                            height: 1,
                            color: gold.withValues(alpha: 0.3),
                          ),
                          _buildPaymentOption(
                            'Credit / Debit Card',
                            'Card payment option',
                            Icons.credit_card,
                          ),
                          Divider(
                            height: 1,
                            color: gold.withValues(alpha: 0.3),
                          ),
                          _buildPaymentOption(
                            'JazzCash',
                            'Mobile wallet option',
                            Icons.account_balance_wallet_outlined,
                          ),
                          Divider(
                            height: 1,
                            color: gold.withValues(alpha: 0.3),
                          ),
                          _buildPaymentOption(
                            'Easypaisa',
                            'Mobile wallet option',
                            Icons.wallet_outlined,
                          ),
                        ],
                      ),
                    ),
                  ),

                const SizedBox(height: 10),

                Text(
                  'Note: Online payment options are currently for demo selection only.',
                  style: TextStyle(
                    fontSize: 12,
                    color: cocoa.withValues(alpha: 0.75),
                  ),
                ),
                const SizedBox(height: 28),

                const Text(
                  'Order Summary',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF651D32),
                  ),
                ),
                const SizedBox(height: 12),

                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total Items'),
                          Text('${cart.itemCount}'),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Subtotal'),
                          Text('Rs. ${cart.totalPrice}'),
                        ],
                      ),
                      const Divider(height: 25),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total Amount',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: burgundy,
                              fontSize: 17,
                            ),
                          ),
                          Text(
                            'Rs. ${cart.totalPrice}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: burgundy,
                              fontSize: 19,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),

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
                    onPressed: isPlacingOrder || isLoadingPayment
                        ? null
                        : _placeOrder,
                    child: isPlacingOrder
                        ? const SizedBox(
                            height: 23,
                            width: 23,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : const Text(
                            'Place Order',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildPaymentOption(
    String value,
    String subtitle,
    IconData icon,
  ) {
    return RadioListTile<String>(
      value: value,
      activeColor: burgundy,
      title: Text(
        value,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: cocoa,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(color: cocoa),
      ),
      secondary: Icon(
        icon,
        color: burgundy,
        size: 28,
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, color: burgundy),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
