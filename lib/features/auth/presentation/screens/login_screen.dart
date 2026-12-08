import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/offline_banner.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/login_session.dart';
import '../../domain/entities/union_location.dart';
import '../providers/auth_providers.dart';

/// Native `LoginActivity`: white wave header with the logo, then the form on
/// the brand-blue background (same look as the welcome screen before it).
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  static const Color brand = AppColors.primary;
  static const Color brandDeep = Color(0xFF004F94);
  static const Color brandSoft = Color(0xFF1A7FD4);

  /// Text on the white fields and header.
  static const Color ink = Color(0xFF1A2332);
  static const Color inkMuted = Color(0xFF5A6B7D);
  static const Color inkHint = Color(0xFF8A97A8);

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _userController = TextEditingController();
  final _passwordController = TextEditingController();
  final _passwordFocus = FocusNode();
  bool _obscure = true;

  @override
  void initState() {
    super.initState();
    // Dark status icons over the white header; nav bar blends with the blue.
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: LoginScreen.brandDeep,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
    );
  }

  @override
  void dispose() {
    // Hand the light navigation bar back to the screens after login. Status
    // bar fields are left out so the next screen's own style is not undone.
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );
    _userController.dispose();
    _passwordController.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  Future<void> _openPlayStore() async {
    final uri = Uri.parse(EnvConfig.playStoreUrl);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  Future<void> _pickUnion(List<UnionLocation> locations) async {
    if (!mounted) return;
    final selected = ref.read(loginControllerProvider).selectedLocation;
    final picked = await showDialog<UnionLocation>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.35),
      builder: (ctx) =>
          _UnionPickerDialog(locations: locations, selected: selected),
    );
    if (picked != null && mounted) {
      await ref
          .read(loginControllerProvider.notifier)
          .onLocationSelected(picked);
    }
  }

  void _submit() {
    final state = ref.read(loginControllerProvider);
    if (state.forceUpdate || state.isSubmitting) return;
    FocusScope.of(context).unfocus();
    ref
        .read(loginControllerProvider.notifier)
        .login(
          userId: _userController.text,
          password: _passwordController.text,
        );
  }

  void _openForgotPassword() {
    if (ref.read(loginControllerProvider).selectedLocation == null) {
      context.showSnackBar(
        AppLocalizations.of(context).pleaseSelectUnion,
        isError: true,
      );
      return;
    }
    context.pushNamed(RouteNames.forgotPassword);
  }

  @override
  Widget build(BuildContext context) {
    final locationsAsync = ref.watch(locationsProvider);
    final loginState = ref.watch(loginControllerProvider);
    final l10n = AppLocalizations.of(context);

    ref.listen<LoginUiState>(loginControllerProvider, (prev, next) {
      if (next.errorMessage != null &&
          next.errorMessage != prev?.errorMessage) {
        context.showSnackBar(next.errorMessage!, isError: true);
      }
      if (next.destination != null &&
          next.destination != prev?.destination &&
          next.session != null) {
        context.showSnackBar(AppLocalizations.of(context).welcome);
        switch (next.destination) {
          case PostLoginDestination.dashboard:
            context.goNamed(RouteNames.home);
          case PostLoginDestination.rpList:
            context.goNamed(RouteNames.rpVlcList);
          case PostLoginDestination.zoneReport:
            context.goNamed(RouteNames.zoneReport);
          case PostLoginDestination.unsupported:
          case null:
            break;
        }
      }
      if (next.forceUpdate && !(prev?.forceUpdate ?? false)) {
        _showForceUpdateDialog();
      }
    });

    final isOnline = ref.watch(isOnlineProvider).valueOrNull ?? true;
    final busy = loginState.isSubmitting;

    // The screen has one fixed brand look (white fields on blue), so it always
    // uses the light theme regardless of the app's theme mode.
    return Theme(
      data: AppTheme.light,
      child: Scaffold(
        backgroundColor: LoginScreen.brandDeep,
        body: Column(
          children: [
            const OfflineBanner(),
            Expanded(
              // The offline strip already covers the status bar when shown.
              child: MediaQuery.removePadding(
                context: context,
                removeTop: !isOnline,
                child: _LoginBackground(
                  child: SingleChildScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    child: Column(
                      children: [
                        _LoginHeader(
                          title: l10n.login,
                          subtitle: l10n.signInSubtitle,
                        ),
                        _FormEntrance(
                          child: Padding(
                            padding: EdgeInsets.fromLTRB(
                              22,
                              22,
                              22,
                              24 + MediaQuery.paddingOf(context).bottom,
                            ),
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 440),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  _FieldLabel(l10n.selectUnion),
                                  locationsAsync.when(
                                    loading: () => _FieldShell(
                                      child: _UnionLoading(
                                        message: l10n.loadingUnions,
                                      ),
                                    ),
                                    error: (e, _) => _UnionError(
                                      message: e is NetworkFailure
                                          ? l10n.noInternet
                                          : l10n.failedLoadUnions,
                                      retryLabel: l10n.retry,
                                      onRetry: () =>
                                          ref.invalidate(locationsProvider),
                                    ),
                                    data: (locations) => Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        _UnionPickerField(
                                          hint: l10n.pleaseSelectUnion,
                                          selected: loginState.selectedLocation,
                                          enabled:
                                              !busy && locations.isNotEmpty,
                                          onTap: () => _pickUnion(locations),
                                        ),
                                        if (!isOnline) ...[
                                          const SizedBox(height: 8),
                                          Text(
                                            l10n.offlineCachedUnions,
                                            style: TextStyle(
                                              color: Colors.white.withValues(
                                                alpha: 0.85,
                                              ),
                                              fontSize: 12.5,
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  _FieldLabel(l10n.userId),
                                  _LoginTextField(
                                    controller: _userController,
                                    hint: l10n.enterUserId,
                                    icon: Icons.person_outline_rounded,
                                    enabled: !busy,
                                    textInputAction: TextInputAction.next,
                                    onSubmitted: (_) =>
                                        _passwordFocus.requestFocus(),
                                  ),
                                  const SizedBox(height: 16),
                                  _FieldLabel(l10n.password),
                                  _LoginTextField(
                                    controller: _passwordController,
                                    focusNode: _passwordFocus,
                                    hint: '••••••••',
                                    icon: Icons.lock_outline_rounded,
                                    enabled: !busy,
                                    obscureText: _obscure,
                                    textInputAction: TextInputAction.done,
                                    onSubmitted: (_) => _submit(),
                                    suffix: IconButton(
                                      onPressed: () =>
                                          setState(() => _obscure = !_obscure),
                                      color: LoginScreen.inkMuted,
                                      icon: Icon(
                                        _obscure
                                            ? Icons.visibility_outlined
                                            : Icons.visibility_off_outlined,
                                      ),
                                    ),
                                  ),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: _LinkButton(
                                      label: l10n.resetPassword,
                                      onPressed:
                                          loginState.selectedLocation == null
                                          ? null
                                          : () => context.pushNamed(
                                              RouteNames.resetPassword,
                                            ),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  _ContinueButton(
                                    label: l10n.continueLabel,
                                    isLoading: busy,
                                    onPressed: loginState.forceUpdate
                                        ? null
                                        : _submit,
                                  ),
                                  if (loginState.showForgotPassword) ...[
                                    const SizedBox(height: 6),
                                    Center(
                                      child: _LinkButton(
                                        label: l10n.forgotPassword,
                                        onPressed: _openForgotPassword,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showForceUpdateDialog() {
    final l10n = AppLocalizations.of(context);
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return PopScope(
          canPop: false,
          child: AlertDialog(
            title: Text(l10n.updateRequired),
            content: Text(l10n.updateRequiredBody),
            actions: [
              FilledButton(
                onPressed: () async {
                  await _openPlayStore();
                },
                child: Text(l10n.updateOnPlayStore),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Brand gradient with two faint orbs, shared with the welcome screen's look.
class _LoginBackground extends StatelessWidget {
  const _LoginBackground({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            LoginScreen.brandSoft,
            LoginScreen.brand,
            LoginScreen.brandDeep,
          ],
          stops: [0.0, 0.45, 1.0],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            top: size.height * 0.42,
            left: -60,
            child: const _GlowOrb(diameter: 170),
          ),
          const Positioned(
            bottom: -70,
            right: -60,
            child: _GlowOrb(diameter: 220),
          ),
          child,
        ],
      ),
    );
  }
}

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({required this.diameter});

  final double diameter;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: diameter,
        height: diameter,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withValues(alpha: 0.07),
        ),
      ),
    );
  }
}

/// White wave with the title, subtitle and logo (native `login_wave`).
class _LoginHeader extends StatelessWidget {
  const _LoginHeader({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  /// How far the logo hangs below the wave onto the blue.
  static const _logoOverhang = 34.0;

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;
    // A little more air above the title on taller screens.
    final topGap = (MediaQuery.sizeOf(context).height * 0.045).clamp(
      20.0,
      48.0,
    );
    final textTheme = Theme.of(context).textTheme;
    return Stack(
      children: [
        const Positioned.fill(
          bottom: _logoOverhang,
          child: CustomPaint(painter: _LoginWavePainter()),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(24, topInset + topGap, 24, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                title,
                textAlign: TextAlign.center,
                style: textTheme.headlineMedium?.copyWith(
                  color: LoginScreen.brandDeep,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: textTheme.bodyLarge?.copyWith(
                  color: LoginScreen.inkMuted,
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: Image.asset(
                  'assets/images/welcome/logo.png',
                  height: 96,
                  fit: BoxFit.contain,
                  filterQuality: FilterQuality.high,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _LoginWavePainter extends CustomPainter {
  const _LoginWavePainter();

  Path _wave(Size size, double drop) {
    final w = size.width;
    final h = size.height + drop;
    return Path()
      ..moveTo(0, 0)
      ..lineTo(w, 0)
      ..lineTo(w, h - 44)
      ..cubicTo(w * 0.72, h + 10, w * 0.36, h - 64, 0, h - 14)
      ..close();
  }

  @override
  void paint(Canvas canvas, Size size) {
    // Soft echo of the wave, then the solid white on top.
    canvas.drawPath(
      _wave(size, 16),
      Paint()..color = Colors.white.withValues(alpha: 0.22),
    );
    canvas.drawPath(_wave(size, 0), Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Fades and lifts the form in once when the screen opens.
class _FormEntrance extends StatelessWidget {
  const _FormEntrance({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 550),
      curve: Curves.easeOutCubic,
      builder: (context, t, child) => Opacity(
        opacity: t,
        child: Transform.translate(
          offset: Offset(0, 18 * (1 - t)),
          child: child,
        ),
      ),
      child: child,
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 15,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.1,
        ),
      ),
    );
  }
}

const _fieldRadius = BorderRadius.all(Radius.circular(16));

/// Drop shadow under the white fields so they lift off the blue.
class _FieldShadow extends StatelessWidget {
  const _FieldShadow({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: _fieldRadius,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.14),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: child,
    );
  }
}

/// White rounded box with the same height as the text fields.
class _FieldShell extends StatelessWidget {
  const _FieldShell({required this.child, this.onTap, this.dimmed = false});

  final Widget child;
  final VoidCallback? onTap;
  final bool dimmed;

  @override
  Widget build(BuildContext context) {
    return _FieldShadow(
      child: Material(
        color: Colors.white.withValues(alpha: dimmed ? 0.86 : 1),
        borderRadius: _fieldRadius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 54),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

class _LoginTextField extends StatelessWidget {
  const _LoginTextField({
    required this.controller,
    required this.hint,
    required this.icon,
    required this.enabled,
    this.focusNode,
    this.obscureText = false,
    this.textInputAction,
    this.onSubmitted,
    this.suffix,
  });

  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final bool enabled;
  final FocusNode? focusNode;
  final bool obscureText;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onSubmitted;
  final Widget? suffix;

  static const _noBorder = OutlineInputBorder(
    borderRadius: _fieldRadius,
    borderSide: BorderSide.none,
  );

  @override
  Widget build(BuildContext context) {
    return _FieldShadow(
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        enabled: enabled,
        obscureText: obscureText,
        textInputAction: textInputAction,
        onSubmitted: onSubmitted,
        cursorColor: LoginScreen.brand,
        style: const TextStyle(
          color: LoginScreen.ink,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(
            color: LoginScreen.inkHint,
            fontWeight: FontWeight.w400,
          ),
          prefixIcon: Icon(icon, color: LoginScreen.brand, size: 22),
          suffixIcon: suffix,
          filled: true,
          fillColor: Colors.white.withValues(alpha: enabled ? 1 : 0.86),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 16,
          ),
          border: _noBorder,
          enabledBorder: _noBorder,
          disabledBorder: _noBorder,
          // Light ring that reads on both the white fill and the blue behind.
          focusedBorder: const OutlineInputBorder(
            borderRadius: _fieldRadius,
            borderSide: BorderSide(color: Color(0xFF9CD0FF), width: 2),
          ),
        ),
      ),
    );
  }
}

class _UnionPickerField extends StatelessWidget {
  const _UnionPickerField({
    required this.hint,
    required this.selected,
    required this.enabled,
    required this.onTap,
  });

  final String hint;
  final UnionLocation? selected;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hasValue = selected != null;
    return Semantics(
      button: true,
      enabled: enabled,
      child: _FieldShell(
        onTap: enabled ? onTap : null,
        dimmed: !enabled,
        child: Row(
          children: [
            const Icon(
              Icons.location_city_rounded,
              color: LoginScreen.brand,
              size: 22,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                hasValue ? selected!.name : hint,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: hasValue ? FontWeight.w600 : FontWeight.w400,
                  color: hasValue ? LoginScreen.ink : LoginScreen.inkHint,
                ),
              ),
            ),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              color: enabled ? LoginScreen.brand : LoginScreen.inkHint,
            ),
          ],
        ),
      ),
    );
  }
}

class _UnionLoading extends StatelessWidget {
  const _UnionLoading({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const SizedBox.square(
          dimension: 20,
          child: CircularProgressIndicator(
            strokeWidth: 2.2,
            color: LoginScreen.brand,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Text(
            message,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: LoginScreen.inkMuted, fontSize: 15),
          ),
        ),
      ],
    );
  }
}

class _UnionError extends StatelessWidget {
  const _UnionError({
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  final String message;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 6, 6, 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: _fieldRadius,
        border: Border.all(color: Colors.white.withValues(alpha: 0.35)),
      ),
      child: Row(
        children: [
          const Icon(Icons.error_outline_rounded, color: Colors.white),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          TextButton.icon(
            onPressed: onRetry,
            style: TextButton.styleFrom(foregroundColor: Colors.white),
            icon: const Icon(Icons.refresh_rounded, size: 18),
            label: Text(
              retryLabel,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

/// White text link on the blue background.
class _LinkButton extends StatelessWidget {
  const _LinkButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    // Start from the theme style so the label keeps the app font.
    final base = Theme.of(context).textTheme.labelLarge ?? const TextStyle();
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: Colors.white,
        disabledForegroundColor: Colors.white.withValues(alpha: 0.5),
        textStyle: base.copyWith(fontSize: 14, fontWeight: FontWeight.w700),
      ),
      child: Text(label),
    );
  }
}

/// White pill button, matching the welcome screen's "Let's Go".
class _ContinueButton extends StatelessWidget {
  const _ContinueButton({
    required this.label,
    required this.isLoading,
    required this.onPressed,
  });

  final String label;
  final bool isLoading;
  final VoidCallback? onPressed;

  static const _radius = BorderRadius.all(Radius.circular(30));

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null && !isLoading;
    return Opacity(
      opacity: onPressed == null ? 0.6 : 1,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: _radius,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Material(
          color: Colors.white,
          borderRadius: _radius,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: enabled ? onPressed : null,
            child: SizedBox(
              height: 56,
              child: Center(
                child: isLoading
                    ? const SizedBox.square(
                        dimension: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.6,
                          color: LoginScreen.brand,
                        ),
                      )
                    : Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Text(
                              label,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: LoginScreen.brandDeep,
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.2,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Container(
                            width: 30,
                            height: 30,
                            decoration: const BoxDecoration(
                              color: LoginScreen.brand,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.arrow_forward_rounded,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Compact centered dialog — max ~45% screen height, never full-screen.
class _UnionPickerDialog extends StatefulWidget {
  const _UnionPickerDialog({required this.locations, required this.selected});

  final List<UnionLocation> locations;
  final UnionLocation? selected;

  @override
  State<_UnionPickerDialog> createState() => _UnionPickerDialogState();
}

class _UnionPickerDialogState extends State<_UnionPickerDialog> {
  late final TextEditingController _search;
  late List<UnionLocation> _filtered;

  @override
  void initState() {
    super.initState();
    _search = TextEditingController();
    _filtered = widget.locations;
    _search.addListener(_onSearch);
  }

  void _onSearch() {
    final q = _search.text.trim().toLowerCase();
    setState(() {
      if (q.isEmpty) {
        _filtered = widget.locations;
      } else {
        _filtered = widget.locations
            .where((e) => e.name.toLowerCase().contains(q))
            .toList(growable: false);
      }
    });
  }

  @override
  void dispose() {
    _search
      ..removeListener(_onSearch)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final media = MediaQuery.of(context);
    final maxH = media.size.height * 0.45;
    final maxW = media.size.width.clamp(280.0, 360.0);

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 28, vertical: 40),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      clipBehavior: Clip.antiAlias,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxW, maxHeight: maxH),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 14, 8, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.selectUnion,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: scheme.onSurface,
                      ),
                    ),
                  ),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
              child: TextField(
                controller: _search,
                autofocus: false,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: l10n.searchUnion,
                  isDense: true,
                  prefixIcon: const Icon(Icons.search_rounded, size: 20),
                  filled: true,
                  fillColor: scheme.surfaceContainerHighest,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const Divider(height: 1),
            Flexible(
              child: _filtered.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        l10n.noUnionFound,
                        style: TextStyle(color: scheme.onSurfaceVariant),
                      ),
                    )
                  : ListView.separated(
                      shrinkWrap: true,
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      itemCount: _filtered.length,
                      separatorBuilder: (_, _) =>
                          const Divider(height: 1, indent: 16, endIndent: 16),
                      itemBuilder: (context, index) {
                        final item = _filtered[index];
                        final isSelected = widget.selected?.code == item.code;
                        return ListTile(
                          dense: true,
                          visualDensity: VisualDensity.compact,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                          ),
                          leading: Icon(
                            isSelected
                                ? Icons.radio_button_checked
                                : Icons.radio_button_off,
                            color: isSelected ? scheme.primary : scheme.outline,
                            size: 20,
                          ),
                          title: Text(
                            item.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontWeight: isSelected
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              fontSize: 15,
                              color: scheme.onSurface,
                            ),
                          ),
                          onTap: () => Navigator.of(context).pop(item),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
