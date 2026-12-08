import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:saras_pro/core/constants/storage_keys.dart';
import 'package:saras_pro/core/di/core_providers.dart';
import 'package:saras_pro/core/l10n/locale_provider.dart';
import 'package:saras_pro/features/settings/presentation/screens/change_language_screen.dart';
import 'package:saras_pro/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/test_prefs.dart';

void main() {
  testWidgets('ChangeLanguageScreen switches PREF_LANGUAGE to Hindi',
      (tester) async {
    final prefs = await createTestPrefs(
      values: {StorageKeys.prefLanguage: 'en'},
    );

    final router = GoRouter(
      initialLocation: '/settings/language',
      routes: [
        GoRoute(
          path: '/',
          builder: (_, __) => const Scaffold(body: Text('home')),
          routes: [
            GoRoute(
              path: 'settings/language',
              builder: (_, __) => const ChangeLanguageScreen(),
            ),
          ],
        ),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          prefsServiceProvider.overrideWithValue(prefs),
          appLocaleProvider.overrideWith(
            (ref) => AppLocaleController(
              prefs: prefs,
              initial: const Locale('en'),
            ),
          ),
        ],
        child: MaterialApp.router(
          locale: const Locale('en'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          routerConfig: router,
        ),
      ),
    );

    expect(find.text('Change Language'), findsOneWidget);
    expect(find.byType(ListTile), findsNWidgets(2));

    // Second tile is Hindi (title + subtitle both contain "Hindi").
    await tester.tap(find.byType(ListTile).at(1));
    await tester.pumpAndSettle();

    final stored = await SharedPreferences.getInstance();
    expect(stored.getString(StorageKeys.prefLanguage), 'hi');
    expect(find.text('home'), findsOneWidget);
  });
}
