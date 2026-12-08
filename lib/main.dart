import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/di/core_providers.dart';
import 'core/utils/app_logger.dart';
import 'features/notifications/data/fcm_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load env + prefs in parallel so first frame is not double-awaited.
  late final SharedPreferences prefs;
  await Future.wait<void>([
    () async {
      try {
        await dotenv.load(fileName: '.env');
      } catch (e) {
        AppLogger.e('dotenv load failed — continuing with defaults', e);
      }
    }(),
    () async {
      prefs = await SharedPreferences.getInstance();
    }(),
  ]);

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
      ],
      child: const SarasProApp(),
    ),
  );

  // After first frame: orientation lock + FCM (never block splash UI).
  WidgetsBinding.instance.addPostFrameCallback((_) {
    unawaited(
      SystemChrome.setPreferredOrientations(const [
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]),
    );
    unawaited(() async {
      try {
        // Permission dialog is deferred until after splash/welcome.
        await FcmService.instance.initialize(requestPermission: false);
      } catch (e, st) {
        AppLogger.e('FCM init failed', e, st);
      }
    }());
  });
}
