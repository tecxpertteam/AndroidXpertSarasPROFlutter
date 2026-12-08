import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/constants/storage_keys.dart';
import '../../../core/utils/app_logger.dart';
import 'fcm_payload.dart';

/// Native channel id `10463` / name `OAP`.
const kFcmAndroidChannelId = '10463';
const kFcmAndroidChannelName = 'OAP';
const kFcmNotificationPayload = 'open_notifications';

/// Top-level background handler (required by firebase_messaging).
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  // System tray handles notification payloads; keep isolate side-effect free.
  debugPrint('FCM background: ${message.messageId}');
}

typedef FcmTapCallback = void Function();

/// Receive-only FCM bootstrap — native never POSTs the device token.
class FcmService {
  FcmService._();

  static final FcmService instance = FcmService._();

  final FlutterLocalNotificationsPlugin _local =
      FlutterLocalNotificationsPlugin();

  FcmTapCallback? onNotificationTap;
  bool _initialized = false;

  /// [requestPermission] false during cold start so the Android notification
  /// dialog does not cover the splash screen.
  Future<void> initialize({bool requestPermission = true}) async {
    if (_initialized || kIsWeb) return;
    if (defaultTargetPlatform != TargetPlatform.android &&
        defaultTargetPlatform != TargetPlatform.iOS) {
      return;
    }

    try {
      await Firebase.initializeApp().timeout(const Duration(seconds: 5));
    } catch (e) {
      AppLogger.e('Firebase.initializeApp failed', e);
      return;
    }

    try {
      FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

      await _initLocalNotifications().timeout(const Duration(seconds: 4));
      if (requestPermission) {
        await _requestPermission().timeout(const Duration(seconds: 4));
      }

      final messaging = FirebaseMessaging.instance;
      await messaging
          .setForegroundNotificationPresentationOptions(
            alert: true,
            badge: true,
            sound: true,
          )
          .timeout(const Duration(seconds: 2));

      // getToken can hang without Play Services / network — never block forever.
      final token = await messaging.getToken().timeout(
        const Duration(seconds: 6),
        onTimeout: () => null,
      );
      await _persistToken(token);
      messaging.onTokenRefresh.listen(_persistToken);

      FirebaseMessaging.onMessage.listen(_showForegroundNotification);
      FirebaseMessaging.onMessageOpenedApp.listen((_) => _handleTap());

      final initial = await messaging.getInitialMessage().timeout(
        const Duration(seconds: 2),
        onTimeout: () => null,
      );
      if (initial != null) {
        scheduleMicrotask(_handleTap);
      }

      _initialized = true;
      AppLogger.i('FCM initialized (receive-only; token not uploaded)');
    } catch (e, st) {
      AppLogger.e('FCM setup incomplete', e, st);
    }
  }

  /// Call after splash/welcome so permission UI does not block first paint.
  Future<void> ensurePermission() async {
    if (kIsWeb) return;
    try {
      await _requestPermission().timeout(const Duration(seconds: 4));
    } catch (e) {
      AppLogger.e('FCM permission request failed', e);
    }
  }

  Future<void> _initLocalNotifications() async {
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosInit = DarwinInitializationSettings();
    await _local.initialize(
      settings: const InitializationSettings(
        android: androidInit,
        iOS: iosInit,
      ),
      onDidReceiveNotificationResponse: (response) {
        if (response.payload == kFcmNotificationPayload) {
          _handleTap();
        }
      },
    );

    final androidPlugin = _local
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    await androidPlugin?.createNotificationChannel(
      const AndroidNotificationChannel(
        kFcmAndroidChannelId,
        kFcmAndroidChannelName,
        description: 'Saras Procurement push notifications',
        importance: Importance.high,
      ),
    );
  }

  Future<void> _requestPermission() async {
    final messaging = FirebaseMessaging.instance;
    await messaging.requestPermission(alert: true, badge: true, sound: true);
    final androidPlugin = _local
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    await androidPlugin?.requestNotificationsPermission();
  }

  Future<void> _persistToken(String? token) async {
    if (token == null || token.isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(StorageKeys.prefFcmDeviceToken, token);
    AppLogger.i('FCM token cached locally');
  }

  Future<void> _showForegroundNotification(RemoteMessage message) async {
    final payload = FcmPayload.fromRemoteMessage(message);
    if (payload.title.isEmpty && payload.body.isEmpty) return;

    await _local.show(
      id: message.hashCode,
      title: payload.title,
      body: payload.body,
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          kFcmAndroidChannelId,
          kFcmAndroidChannelName,
          channelDescription: 'Saras Procurement push notifications',
          importance: Importance.high,
          priority: Priority.high,
          styleInformation: BigTextStyleInformation(
            payload.body,
            contentTitle: payload.title,
          ),
        ),
        iOS: const DarwinNotificationDetails(),
      ),
      payload: kFcmNotificationPayload,
    );
  }

  void _handleTap() {
    onNotificationTap?.call();
  }
}
