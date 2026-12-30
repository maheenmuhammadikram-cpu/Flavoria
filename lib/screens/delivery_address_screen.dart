
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

const Color addressBurgundy = Color(0xFF651D32);
const Color addressGold = Color(0xFFD6A65D);
const Color addressIvory = Color(0xFFF8F0E5);
const Color addressCocoa = Color(0xFF49332F);

class DeliveryAddressScreen extends StatefulWidget {
  const DeliveryAddressScreen({super.key});

  @override
  State<DeliveryAddressScreen> createState() =>
      _DeliveryAddressScreenState();
}

class _DeliveryAddressScreenState
    extends State<DeliveryAddressScreen> {
  static const String _nameKey = 'deliveryName';
  static const String _phoneKey = 'deliveryPhone';
  static const String _addressKey = 'deliveryAddress';
  static const String _cityKey = 'deliveryCity';

  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController =
      TextEditingController();

  final TextEditingController _phoneController =
      TextEditingController();

  final TextEditingController _addressController =
      TextEditingController();

  final TextEditingController _cityController =
      TextEditingController();

  bool isLoading = true;
  bool isSaving = false;

  @override
  void initState() {
    super.initState();
    _loadAddress();
  }

  Future<void> _loadAddress() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      if (!mounted) return;

      _nameController.text = prefs.getString(_nameKey) ?? '';
      _phoneController.text = prefs.getString(_phoneKey) ?? '';
      _addressController.text = prefs.getString(_addressKey) ?? '';
      _cityController.text = prefs.getString(_cityKey) ?? '';

      setState(() {
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    super.dispose();
  }

  Widget _buildTextField({
    required String label,
    required IconData icon,
    required TextEditingController controller,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Please enter $label';
        }
        return null;
      },
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: addressBurgundy),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(
            color: addressBurgundy,
            width: 2,
          ),
        ),
      ),
    );
  }

  Future<void> _saveAddress() async {
    if (isSaving || !_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      isSaving = true;
    });

    final address = {
      'name': _nameController.text.trim(),
      'phone': _phoneController.text.trim(),
      'address': _addressController.text.trim(),
      'city': _cityController.text.trim(),
    };

    try {
      final prefs = await SharedPreferences.getInstance();

      await prefs.setString(_nameKey, address['name']!);
      await prefs.setString(_phoneKey, address['phone']!);
      await prefs.setString(_addressKey, address['address']!);
      await prefs.setString(_cityKey, address['city']!);

      if (!mounted) return;

      Navigator.pop(context, address);
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isSaving = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not save delivery address.'),
          backgroundColor: addressBurgundy,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: addressIvory,
      appBar: AppBar(
        title: const Text(
          'DELIVERY ADDRESS',
          style: TextStyle(
            color: addressIvory,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        backgroundColor: addressBurgundy,
        iconTheme: const IconThemeData(color: addressIvory),
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: addressBurgundy,
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Where should we deliver?',
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                        color: addressBurgundy,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Enter your details to receive your delicious food.',
                      style: TextStyle(
                        color: addressCocoa,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 25),

                    _buildTextField(
                      label: 'Full Name',
                      icon: Icons.person_rounded,
                      controller: _nameController,
                    ),
                    const SizedBox(height: 18),

                    _buildTextField(
                      label: 'Phone Number',
                      icon: Icons.phone_rounded,
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 18),

                    _buildTextField(
                      label: 'Complete Address',
                      icon: Icons.location_on_rounded,
                      controller: _addressController,
                      maxLines: 3,
                    ),
                    const SizedBox(height: 18),

                    _buildTextField(
                      label: 'City',
                      icon: Icons.location_city_rounded,
                      controller: _cityController,
                    ),
                    const SizedBox(height: 30),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: isSaving ? null : _saveAddress,
                        icon: isSaving
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: addressIvory,
                                ),
                              )
                            : const Icon(Icons.save_rounded),
                        label: Text(
                          isSaving ? 'SAVING...' : 'SAVE ADDRESS',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: addressBurgundy,
                          foregroundColor: addressIvory,
                          padding: const EdgeInsets.symmetric(
                            vertical: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
