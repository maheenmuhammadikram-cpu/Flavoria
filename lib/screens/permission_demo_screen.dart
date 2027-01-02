
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

import '../service/permission_service.dart';
import '../service/notification_service.dart';

class PermissionDemoScreen extends StatefulWidget {
  const PermissionDemoScreen({super.key});

  @override
  State<PermissionDemoScreen> createState() =>
      _PermissionDemoScreenState();
}

class _PermissionDemoScreenState
    extends State<PermissionDemoScreen> {
  final PermissionService _permissionService = PermissionService();

  static const Color burgundy = Color(0xFF651D32);
  static const Color ivory = Color(0xFFF8F0E5);
  static const Color cocoa = Color(0xFF49332F);

  final Map<String, String> _statuses = {
    'Camera': 'Not requested',
    'Gallery': 'Not requested',
    'Location': 'Not requested',
    'Notifications': 'Not requested',
  };

  bool _isLoading = false;

  Future<void> _requestPermission({
    required String name,
    required Future<PermissionStatus> Function() request,
  }) async {
    setState(() {
      _isLoading = true;
    });

    try {
      final status = await request();

      if (!mounted) return;

      setState(() {
        _statuses[name] = status.toString().split('.').last;
      });

      if (status.isPermanentlyDenied) {
        _showSettingsDialog(name);
      }
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Permission error: $error')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _requestNotifications() async {
    setState(() {
      _isLoading = true;
    });

    try {
      await NotificationService.requestPermission();

      final status = await Permission.notification.status;

      if (!mounted) return;

      setState(() {
        _statuses['Notifications'] =
            status.toString().split('.').last;
      });

      if (status.isPermanentlyDenied) {
        _showSettingsDialog('Notifications');
      }
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Notification error: $error')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _showSettingsDialog(String permissionName) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Permission Required'),
          content: Text(
            '$permissionName permission is permanently denied. '
            'You can enable it from app settings.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                Navigator.pop(dialogContext);
                await _permissionService.openSettings();
              },
              child: const Text('Open Settings'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _sendTestNotification() async {
    final status = await Permission.notification.status;

    if (!status.isGranted) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please allow notification permission first.',
          ),
        ),
      );
      return;
    }

    try {
      await NotificationService.showTaskCompletedNotification();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Task completion notification sent.'),
        ),
      );
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Notification error: $error')),
      );
    }
  }

  Widget _permissionCard({
    required String title,
    required IconData icon,
    required String status,
    required VoidCallback onPressed,
  }) {
    return Card(
      color: Colors.white,
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: burgundy, size: 27),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      color: burgundy,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Status: $status',
              style: const TextStyle(color: cocoa),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isLoading ? null : onPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: burgundy,
                  foregroundColor: Colors.white,
                ),
                child: Text('Request $title Permission'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ivory,
      appBar: AppBar(
        title: const Text('Permissions & Notifications'),
        backgroundColor: burgundy,
        foregroundColor: Colors.white,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text(
                  'Permission Testing',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: burgundy,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Request permissions and check their current status.',
                  style: TextStyle(color: cocoa),
                ),
                const SizedBox(height: 20),

                _permissionCard(
                  title: 'Camera',
                  icon: Icons.camera_alt,
                  status: _statuses['Camera']!,
                  onPressed: () => _requestPermission(
                    name: 'Camera',
                    request: _permissionService.requestCameraPermission,
                  ),
                ),

                _permissionCard(
                  title: 'Gallery',
                  icon: Icons.photo_library,
                  status: _statuses['Gallery']!,
                  onPressed: () => _requestPermission(
                    name: 'Gallery',
                    request: _permissionService.requestGalleryPermission,
                  ),
                ),

                _permissionCard(
                  title: 'Location',
                  icon: Icons.location_on,
                  status: _statuses['Location']!,
                  onPressed: () => _requestPermission(
                    name: 'Location',
                    request: _permissionService.requestLocationPermission,
                  ),
                ),

                _permissionCard(
                  title: 'Notifications',
                  icon: Icons.notifications_active,
                  status: _statuses['Notifications']!,
                  onPressed: _requestNotifications,
                ),

                const SizedBox(height: 12),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _isLoading
                        ? null
                        : _sendTestNotification,
                    icon: const Icon(Icons.task_alt),
                    label: const Text(
                      'Complete Demo Task & Notify',
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: burgundy,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.all(15),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
