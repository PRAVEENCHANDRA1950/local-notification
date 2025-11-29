import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  const initializationSettingsWindows = WindowsInitializationSettings(
    appName: 'Local Notification',
    appUserModelId: "com.example.local_notification",
    guid: '20f2d62e-9774-4a4d-8043-2497da266d58',
  );
  const InitializationSettings initializationSettings = InitializationSettings(
    windows: initializationSettingsWindows,
  );

  await flutterLocalNotificationsPlugin.initialize(initializationSettings);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomePage());
  }
}

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final NotificationDetails notificationDetails = const NotificationDetails(
    windows: WindowsNotificationDetails(),
  );

  Future<void> showNotification() async {
    await flutterLocalNotificationsPlugin.show(
      0,
      "Hello!",
      "This is a Windows local notification",
      notificationDetails,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Local Notification Test")),
      body: Center(
        child: ElevatedButton(
          onPressed: showNotification,
          child: const Text("Show Notification"),
        ),
      ),
    );
  }
}
