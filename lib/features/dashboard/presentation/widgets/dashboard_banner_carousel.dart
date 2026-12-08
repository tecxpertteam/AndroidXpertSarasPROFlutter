import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/services/session_manager.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../society_collection/presentation/providers/society_collection_providers.dart';
import '../../data/models/banner_models.dart';
import '../providers/dashboard_providers.dart';

/// Share of the viewport one slide takes, so neighbours peek in at the edges.
const _viewportFraction = 0.88;

/// Above this width the slide stops growing (see `didChangeDependencies`).
const _maxPhoneWidth = 480.0;

/// Horizontal gap between slides (applied as half on each side).
const _slideGap = 12.0;

/// Room under each slide for its drop shadow (PageView clips its viewport).
const _shadowSpace = 16.0;

const _slideRadius = BorderRadius.all(Radius.circular(20));

/// Height of the ledger summary slides (type V).
const _ledgerCardHeight = 156.0;

class DashboardBannerCarousel extends ConsumerStatefulWidget {
  const DashboardBannerCarousel({super.key});

  @override
  ConsumerState<DashboardBannerCarousel> createState() =>
      _DashboardBannerCarouselState();
}

class _DashboardBannerCarouselState
    extends ConsumerState<DashboardBannerCarousel> {
  late PageController _pageController;
  double _fraction = 0;
  int _page = 0;
  int _timerLength = 0;
  Timer? _timer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Phones: one slide with neighbours peeking in. Wider screens keep the
    // slide at phone size and show more of its neighbours instead of
    // stretching (and cropping) the artwork.
    final width = MediaQuery.sizeOf(context).width;
    final fraction = width <= _maxPhoneWidth
        ? _viewportFraction
        : _viewportFraction * _maxPhoneWidth / width;
    if ((fraction - _fraction).abs() < 0.001) return;

    final previous = _fraction == 0 ? null : _pageController;
    _fraction = fraction;
    _pageController = PageController(
      viewportFraction: fraction,
      initialPage: _page,
    );
    if (previous != null) {
      // Dispose once the PageView has switched to the new controller.
      WidgetsBinding.instance.addPostFrameCallback((_) => previous.dispose());
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _restartTimer(int length) {
    if (length == _timerLength && _timer != null) return;
    _timerLength = length;
    _timer?.cancel();
    if (length <= 1) return;
    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!mounted || !_pageController.hasClients) return;
      final next = (_page + 1) % length;
      _pageController.animateToPage(
        next,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    });
  }

  Future<void> _onSessionExpired(String? message) async {
    if (!SessionManager.isSessionExpiredMessage(message)) return;
    final force = await ref.read(sessionManagerProvider).shouldForceLogout();
    if (!force || !mounted) return;
    await ref.read(loginControllerProvider.notifier).logout();
    if (!mounted) return;
    context.goNamed(RouteNames.login);
  }

  void _openSociety(LedgerDashboardItem item) {
    final date = item.date?.trim();
    if (date == null || date.isEmpty) return;
    context.pushNamed(
      RouteNames.societyCollection,
      extra: SocietyCollectionArgs(initialDate: date),
    );
  }

  Widget _imageCarousel() {
    return _ImageCarousel(
      pageController: _pageController,
      viewportFraction: _fraction,
      page: _page,
      onPageChanged: (i) => setState(() => _page = i),
      onReady: _restartTimer,
    );
  }

  @override
  Widget build(BuildContext context) {
    final userType = ref
        .watch(prefsServiceProvider)
        .userAppType
        .trim()
        .toUpperCase();

    // Native: only type V calls GetLedgerDashboard; others use static banners.
    if (userType != 'V') return _imageCarousel();

    final async = ref.watch(dashboardBannerProvider);
    return async.when(
      loading: () => const _LoadingSlide(),
      error: (e, _) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _onSessionExpired('$e');
        });
        return _imageCarousel();
      },
      data: (items) {
        if (items.isEmpty) return _imageCarousel();
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _restartTimer(items.length);
        });
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: _ledgerCardHeight + _shadowSpace,
              child: PageView.builder(
                controller: _pageController,
                itemCount: items.length,
                onPageChanged: (i) => setState(() => _page = i),
                itemBuilder: (context, index) {
                  final item = items[index];
                  return _Slide(
                    child: _LedgerCard(
                      item: item,
                      onTap: () => _openSociety(item),
                    ),
                  );
                },
              ),
            ),
            _Dots(count: items.length, index: _page),
          ],
        );
      },
    );
  }
}

/// Rounded, elevated frame shared by every carousel slide.
class _Slide extends StatelessWidget {
  const _Slide({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        _slideGap / 2,
        0,
        _slideGap / 2,
        _shadowSpace,
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: _slideRadius,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.16),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(borderRadius: _slideRadius, child: child),
      ),
    );
  }
}

class _LoadingSlide extends StatelessWidget {
  const _LoadingSlide();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: SizedBox(
          width: _maxPhoneWidth * _viewportFraction,
          height: _ledgerCardHeight + _shadowSpace,
          child: _Slide(
            child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
          ),
        ),
      ),
    );
  }
}

/// Native `banner_1..3` artwork (non-V users, or V with no ledger rows).
class _ImageCarousel extends StatefulWidget {
  const _ImageCarousel({
    required this.pageController,
    required this.viewportFraction,
    required this.page,
    required this.onPageChanged,
    required this.onReady,
  });

  final PageController pageController;
  final double viewportFraction;
  final int page;
  final ValueChanged<int> onPageChanged;
  final ValueChanged<int> onReady;

  static const _banners = [
    'assets/images/dashboard/banner_1.png',
    'assets/images/dashboard/banner_2.png',
    'assets/images/dashboard/banner_3.png',
  ];

  /// Width / height of the banner artwork.
  static const _aspectRatio = 1359 / 900;

  @override
  State<_ImageCarousel> createState() => _ImageCarouselState();
}

class _ImageCarouselState extends State<_ImageCarousel> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onReady(_ImageCarousel._banners.length);
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Height follows the artwork so it is never cropped.
        final slideWidth =
            constraints.maxWidth * widget.viewportFraction - _slideGap;
        final slideHeight = slideWidth / _ImageCarousel._aspectRatio;
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: slideHeight + _shadowSpace,
              child: PageView.builder(
                controller: widget.pageController,
                itemCount: _ImageCarousel._banners.length,
                onPageChanged: widget.onPageChanged,
                itemBuilder: (context, index) {
                  return _Slide(
                    // The artwork has its own rounded corners baked in; scale
                    // slightly so they fall outside the clip.
                    child: Transform.scale(
                      scale: 1.04,
                      child: Image.asset(
                        _ImageCarousel._banners[index],
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                        errorBuilder: (_, _, _) => const _BannerFallback(),
                      ),
                    ),
                  );
                },
              ),
            ),
            _Dots(count: _ImageCarousel._banners.length, index: widget.page),
          ],
        );
      },
    );
  }
}

class _BannerFallback extends StatelessWidget {
  const _BannerFallback();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.brandBlue, AppColors.brandDarkBlue],
        ),
      ),
      child: Center(
        child: Icon(Icons.image_outlined, color: Colors.white70, size: 40),
      ),
    );
  }
}

/// Native `item_slider_text`: latest society collection summary (type V).
class _LedgerCard extends StatelessWidget {
  const _LedgerCard({required this.item, required this.onTap});

  final LedgerDashboardItem item;
  final VoidCallback onTap;

  static String _value(String? raw) {
    final value = raw?.trim() ?? '';
    return value.isEmpty ? '—' : value;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final titleColor = isDark ? scheme.onSurface : AppColors.brandDarkBlue;
    final rejectType = item.rejectType?.trim() ?? '';
    final shift = item.shift?.trim() ?? '';

    return Material(
      color: scheme.surface,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    height: 36,
                    width: 36,
                    decoration: BoxDecoration(
                      color: AppColors.brandBlue.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.calendar_month_rounded,
                      size: 20,
                      color: AppColors.brandBlue,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      _value(item.date),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: titleColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  if (shift.isNotEmpty) _ShiftChip(shift: shift),
                  const SizedBox(width: 2),
                  Icon(
                    Icons.chevron_right_rounded,
                    color: scheme.onSurfaceVariant,
                  ),
                ],
              ),
              const Spacer(),
              Row(
                children: [
                  Expanded(
                    child: _Stat(
                      label: l10n.qty,
                      value: _value(item.qty),
                      color: const Color(0xFF1E88E5),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _Stat(
                      label: '${l10n.fat} %',
                      value: _value(item.fat),
                      color: const Color(0xFFF57C00),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _Stat(
                      label: '${l10n.snf} %',
                      value: _value(item.snf),
                      color: const Color(0xFF00A99D),
                    ),
                  ),
                ],
              ),
              if (rejectType.isNotEmpty) ...[
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      Icons.error_outline_rounded,
                      size: 15,
                      color: scheme.error,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        rejectType,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: scheme.error,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ShiftChip extends StatelessWidget {
  const _ShiftChip({required this.shift});

  final String shift;

  @override
  Widget build(BuildContext context) {
    final isEvening = shift.toUpperCase().startsWith('E');
    final color = isEvening ? const Color(0xFF5E60CE) : const Color(0xFFF59E0B);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isEvening ? Icons.nights_stay_rounded : Icons.wb_sunny_rounded,
            size: 14,
            color: color,
          ),
          const SizedBox(width: 4),
          Text(
            shift,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value, required this.color});

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 2),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              maxLines: 1,
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.onSurface,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Dots extends StatelessWidget {
  const _Dots({required this.count, required this.index});

  final int count;
  final int index;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final selected = i == index;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          margin: const EdgeInsets.symmetric(horizontal: 3),
          height: 6,
          width: selected ? 20 : 6,
          decoration: BoxDecoration(
            color: selected ? AppColors.brandBlue : scheme.outlineVariant,
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}
