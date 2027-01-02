
import 'package:permission_handler/permission_handler.dart';

class PermissionService {
  // Camera permission
  Future<PermissionStatus> requestCameraPermission() async {
    return await Permission.camera.request();
  }

  // Gallery permission
  Future<PermissionStatus> requestGalleryPermission() async {
    return await Permission.photos.request();
  }

  // Location permission
  Future<PermissionStatus> requestLocationPermission() async {
    return await Permission.locationWhenInUse.request();
  }

  // Check whether permission is permanently denied
  Future<bool> isPermanentlyDenied(Permission permission) async {
    return await permission.isPermanentlyDenied;
  }

  // Open app settings if permission is permanently denied
  Future<bool> openSettings() async {
    return await openAppSettings();
  }
}
