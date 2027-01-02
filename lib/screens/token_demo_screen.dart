
import 'package:flutter/material.dart';
import '../services/secure_token_service.dart';

class TokenDemoScreen extends StatefulWidget {
  const TokenDemoScreen({super.key});

  @override
  State<TokenDemoScreen> createState() => _TokenDemoScreenState();
}

class _TokenDemoScreenState extends State<TokenDemoScreen> {
  final SecureTokenService _tokenService = SecureTokenService();

  static const Color burgundy = Color(0xFF651D32);
  static const Color gold = Color(0xFFD6A65D);
  static const Color ivory = Color(0xFFF8F0E5);

  static const String _demoToken = 'FLAVORIA_DEMO_TOKEN_12345';

  String _message = 'No token operation performed yet.';
  bool _isLoading = false;

  Future<void> _saveToken() async {
    setState(() => _isLoading = true);

    try {
      await _tokenService.saveToken(_demoToken);

      if (!mounted) return;

      setState(() {
        _message = 'Demo token saved securely!';
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _message = 'Save failed: $error';
      });
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _readToken() async {
    setState(() => _isLoading = true);

    try {
      final token = await _tokenService.getToken();

      if (!mounted) return;

      setState(() {
        _message = token == null
            ? 'No saved token found.'
            : 'Token successfully retrieved!\n$token';
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _message = 'Read failed: $error';
      });
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _deleteToken() async {
    setState(() => _isLoading = true);

    try {
      await _tokenService.deleteToken();

      if (!mounted) return;

      setState(() {
        _message = 'Saved demo token deleted successfully.';
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _message = 'Delete failed: $error';
      });
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ivory,
      appBar: AppBar(
        title: const Text('Secure Token Storage'),
        backgroundColor: burgundy,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(
              Icons.lock_outline,
              size: 65,
              color: burgundy,
            ),
            const SizedBox(height: 16),
            const Text(
              'Secure Storage Demo',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: burgundy,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Save, retrieve and delete a sample token using secure storage.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 28),

            ElevatedButton.icon(
              onPressed: _isLoading ? null : _saveToken,
              icon: const Icon(Icons.save),
              label: const Text('Save Demo Token'),
              style: ElevatedButton.styleFrom(
                backgroundColor: burgundy,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(14),
              ),
            ),

            const SizedBox(height: 12),

            ElevatedButton.icon(
              onPressed: _isLoading ? null : _readToken,
              icon: const Icon(Icons.visibility),
              label: const Text('Read Saved Token'),
              style: ElevatedButton.styleFrom(
                backgroundColor: gold,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.all(14),
              ),
            ),

            const SizedBox(height: 12),

            OutlinedButton.icon(
              onPressed: _isLoading ? null : _deleteToken,
              icon: const Icon(Icons.delete_outline),
              label: const Text('Delete Saved Token'),
              style: OutlinedButton.styleFrom(
                foregroundColor: burgundy,
                padding: const EdgeInsets.all(14),
              ),
            ),

            const SizedBox(height: 25),

            if (_isLoading)
              const Center(
                child: CircularProgressIndicator(color: burgundy),
              ),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: gold),
              ),
              child: Text(
                _message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: burgundy,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
