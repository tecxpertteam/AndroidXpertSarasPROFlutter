import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routes/route_names.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../notifications/data/fcm_service.dart';

/// Matches native [SplashActivity] — full-bleed `splash_new` image.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  var _navigated = false;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: SystemUiOverlay.values,
    );
    super.dispose();
  }

  void _go(String destination) {
    if (_navigated || !mounted) return;
    _navigated = true;
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: SystemUiOverlay.values,
    );
    switch (destination) {
      case 'home':
        context.goNamed(RouteNames.home);
      case 'rpVlcList':
        context.goNamed(RouteNames.rpVlcList);
      case 'zoneReport':
        context.goNamed(RouteNames.zoneReport);
      case 'welcome':
      default:
        context.goNamed(RouteNames.welcome);
    }
    // Permission dialog after leaving splash (covers welcome + logged-in routes).
    unawaited(FcmService.instance.ensurePermission());
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AsyncValue<String>>(splashDestinationProvider, (previous, next) {
      next.whenOrNull(data: _go, error: (_, _) => _go('welcome'));
    });

    // If provider already completed before listen attached, navigate next frame.
    final current = ref.watch(splashDestinationProvider);
    current.whenOrNull(
      data: (destination) {
        WidgetsBinding.instance.addPostFrameCallback((_) => _go(destination));
      },
      error: (_, _) {
        WidgetsBinding.instance.addPostFrameCallback((_) => _go('welcome'));
      },
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: SizedBox.expand(
        child: Image.asset(
          'assets/images/splash/splash_new.png',
          fit: BoxFit.cover,
          filterQuality: FilterQuality.medium,
          gaplessPlayback: true,
        ),
      ),
    );
  }
}
