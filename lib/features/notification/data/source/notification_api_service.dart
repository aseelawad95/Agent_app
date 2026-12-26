import 'dart:convert';
import 'package:agent_app/core/helper_function/app_navigator.dart';
import 'package:agent_app/core/helper_function/token_helper.dart';
import 'package:agent_app/features/notification/presentation/bloc/get_notification/get_notification_cubit.dart';
import 'package:agent_app/features/notification/presentation/pages/notification_page.dart';
import 'package:agent_app/service_locator.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:http/http.dart' as http;


class NotificationService {
  static final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  static final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  static Future<void> initialize() async {
    await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidSettings);

    await _localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        _openNotificationsPage();
      },
    );

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      _showLocalNotification(message);
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      _handleNotificationTap(message);
    });

    final initialMessage = await _messaging.getInitialMessage();
    if (initialMessage != null) {
      _handleNotificationTap(initialMessage);
    }
  }

  static void _showLocalNotification(RemoteMessage message) {
    const androidDetails = AndroidNotificationDetails(
      'default_channel',
      'Default Notifications',
      channelDescription: 'إشعارات عامة بالتطبيق',
      importance: Importance.high,
      priority: Priority.high,
    );
    const notificationDetails = NotificationDetails(android: androidDetails);

    _localNotifications.show(
      message.hashCode,
      message.notification?.title ?? 'إشعار جديد',
      message.notification?.body ?? '',
      notificationDetails,
      payload: jsonEncode(message.data),
    );
  }

  static void _handleNotificationTap(RemoteMessage message) {
    _openNotificationsPage();
  }

  static void _openNotificationsPage() {
    final nav = navigatorKey.currentState;

    if (nav == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _openNotificationsPage();
      });
      return;
    }

    nav.push(
      MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) => sl<GetNotificationCubit>()..getAllNotification(),
          child: const NotificationPage(),
        ),
      ),
    );
  }

  static Future<void> registerDeviceToken(String fullUrl) async {
    try {
      final fcmToken = await _messaging.getToken();
      if (fcmToken == null) {
        print('لم يتم الحصول على FCM Token');
        return;
      }

      final jwt = await TokenHelper.getToken();
      if (jwt == null) {
        print('لا يوجد JWT، تسجيل التوكن تم إلغاؤه');
        return;
      }

      final response = await http.post(
        Uri.parse(fullUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $jwt',
        },
        body: jsonEncode({'Token': fcmToken}),
      );

      if (response.statusCode == 200) {
        print('تم تسجيل FCM Token بنجاح');
      } else {
        print('فشل تسجيل FCM Token: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      print('استثناء أثناء تسجيل FCM Token: $e');
    }
  }
}