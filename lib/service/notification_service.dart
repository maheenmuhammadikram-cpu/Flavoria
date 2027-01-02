
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  // Initialize notifications
  static Future<void> initialize() async {
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings settings = InitializationSettings(
      android: androidSettings,
    );

    await _notifications.initialize(
      settings: settings,
    );
  }

  // Request notification permission
  static Future<void> requestPermission() async {
    await _notifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
  }

  // Show notification when a task is completed
  static Future<void> showTaskCompletedNotification() async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'flavoria_tasks',
      'Task Notifications',
      channelDescription: 'Notifications for completed tasks',
      importance: Importance.high,
      priority: Priority.high,
    );

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
    );

    await _notifications.show(
      id: 1,
      title: 'Task Completed!',
      body: 'Your FLAVORIA task has been completed successfully.',
      notificationDetails: details,
    );
  }
}
