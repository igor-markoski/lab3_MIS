import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:material_ui/material_ui.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import '../screens/random_meal_screen.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

@pragma('vm:entry-point')
Future<void> firebaseBackgroundHandler(RemoteMessage message) async {
  debugPrint('Background poraka: ${message.notification?.title}');
}

class NotificationService {
  static final FlutterLocalNotificationsPlugin _local =
      FlutterLocalNotificationsPlugin();

  static const AndroidNotificationDetails _androidDetails =
      AndroidNotificationDetails(
    'daily_recipe',
    'Рецепт на денот',
    channelDescription: 'Дневен потсетник за рандом рецепт',
    importance: Importance.high,
    priority: Priority.high,
  );

  static const int reminderHour = 10;
  static const int reminderMinute = 0;

  static Future<void> init() async {
    const settings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
    );
    await _local.initialize(
      settings: settings,
      onDidReceiveNotificationResponse: (response) => _openRandomMeal(),
    );

    final launchDetails = await _local.getNotificationAppLaunchDetails();
    if (launchDetails?.didNotificationLaunchApp ?? false) {
      _openRandomMeal();
    }

    await scheduleDailyReminder();

    final messaging = FirebaseMessaging.instance;
    await messaging.requestPermission();

    final token = await messaging.getToken();
    debugPrint('FCM token: $token');
    await messaging.subscribeToTopic('daily_recipe');

    FirebaseMessaging.onMessage.listen((message) {
      final notification = message.notification;
      if (notification != null) {
        _local.show(
          id: notification.hashCode,
          title: notification.title,
          body: notification.body,
          notificationDetails:
              const NotificationDetails(android: _androidDetails),
        );
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((message) => _openRandomMeal());
    final initialMessage = await messaging.getInitialMessage();
    if (initialMessage != null) {
      _openRandomMeal();
    }
  }

  static Future<void> scheduleDailyReminder() async {
    tz.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('Europe/Skopje'));

    final now = tz.TZDateTime.now(tz.local);
    var time = tz.TZDateTime(
        tz.local, now.year, now.month, now.day, reminderHour, reminderMinute);
    if (time.isBefore(now)) {
      time = time.add(const Duration(days: 1));
    }

    await _local.zonedSchedule(
      id: 0,
      title: 'Рецепт на денот',
      body: 'Отвори ја апликацијата и види го денешниот рандом рецепт!',
      scheduledDate: time,
      notificationDetails: const NotificationDetails(android: _androidDetails),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  static void _openRandomMeal() {
    navigatorKey.currentState?.push(
      MaterialPageRoute(builder: (context) => const RandomMealScreen()),
    );
  }
}
