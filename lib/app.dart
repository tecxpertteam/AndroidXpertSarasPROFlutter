import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/constants/storage_keys.dart';
import 'core/di/core_providers.dart';
import 'core/l10n/locale_provider.dart';
import 'core/routes/app_router.dart';
import 'core/routes/route_names.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_provider.dart';
import 'features/notifications/data/fcm_service.dart';
import 'l10n/app_localizations.dart';

class SarasProApp extends ConsumerStatefulWidget {
  const SarasProApp({super.key});

  @override
  ConsumerState<SarasProApp> createState() => _SarasProAppState();
}

class _SarasProAppState extends ConsumerState<SarasProApp> {
  @override
  void initState() {
    super.initState();
    FcmService.instance.onNotificationTap = () {
      final router = ref.read(appRouterProvider);
      final prefs = ref.read(prefsServiceProvider);
      final loggedIn =
          prefs.getString(StorageKeys.loginStatus).toLowerCase() == 'true';
      // Native opens SplashActivity; logged-in users land on inbox.
      if (loggedIn) {
        router.goNamed(RouteNames.notificationList);
      } else {
        router.go(RoutePaths.splash);
      }
    };
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(appRouterProvider);
    final themeMode = ref.watch(themeModeProvider);
    final locale = ref.watch(appLocaleProvider);

    return MaterialApp.router(
      title: 'Saras Procurement',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: router,
    );
  }
}
