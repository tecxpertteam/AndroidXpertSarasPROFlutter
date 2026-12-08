import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../dashboard/presentation/widgets/dashboard_header.dart';

/// Brand blue for icons and text on a surface. Lightened in dark mode, where
/// the brand blue is too dim to read against dark cards.
Color dbtAccentBlue(BuildContext context) {
  return Theme.of(context).brightness == Brightness.dark
      ? const Color(0xFF7CBCFA)
      : AppColors.brandBlue;
}

/// Blue gradient header matching the dashboard: back button, title and an
/// optional subtitle (society name and code).
class DbtScreenHeader extends StatelessWidget {
  const DbtScreenHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.actions = const [],
  });

  final String title;
  final String? subtitle;

  /// Buttons at the end of the header; use [DbtHeaderAction].
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;
    final textTheme = Theme.of(context).textTheme;
    final hasSubtitle = subtitle != null && subtitle!.trim().isNotEmpty;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Bleeds under the wave below so no hairline shows at the seam.
        const Positioned(
          left: 0,
          right: 0,
          bottom: -2,
          height: 4,
          child: DecoratedBox(
            decoration: BoxDecoration(gradient: dashboardHeaderGradient),
          ),
        ),
        DecoratedBox(
          decoration: const BoxDecoration(gradient: dashboardHeaderGradient),
          // Transparent Material so ink splashes paint above the gradient.
          child: Material(
            type: MaterialType.transparency,
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                4,
                topInset + 6,
                actions.isEmpty ? 16 : 8,
                10,
              ),
              child: Row(
                children: [
                  IconButton(
                    tooltip: MaterialLocalizations.of(
                      context,
                    ).backButtonTooltip,
                    onPressed: () => Navigator.maybePop(context),
                    color: Colors.white,
                    icon: const Icon(Icons.arrow_back_rounded),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Long titles shrink to fit instead of being cut off.
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: AlignmentDirectional.centerStart,
                          child: Text(
                            title,
                            maxLines: 1,
                            style: textTheme.titleLarge?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              height: 1.15,
                            ),
                          ),
                        ),
                        if (hasSubtitle) ...[
                          const SizedBox(height: 2),
                          Text(
                            subtitle!,
                            // Long society names wrap instead of being cut.
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.bodyMedium?.copyWith(
                              color: Colors.white.withValues(alpha: 0.88),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (actions.isNotEmpty) const SizedBox(width: 8),
                  ...actions,
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// White icon button on a soft circle, for [DbtScreenHeader.actions].
class DbtHeaderAction extends StatelessWidget {
  const DbtHeaderAction({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: tooltip,
      onPressed: onPressed,
      icon: Icon(icon),
      style: IconButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: Colors.white.withValues(alpha: 0.18),
      ),
    );
  }
}

/// Pop-up menu button styled like [DbtHeaderAction].
class DbtHeaderMenu<T> extends StatelessWidget {
  const DbtHeaderMenu({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.items,
    required this.onSelected,
    this.enabled = true,
  });

  final IconData icon;
  final String tooltip;
  final List<PopupMenuEntry<T>> items;
  final ValueChanged<T> onSelected;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<T>(
      enabled: enabled,
      tooltip: tooltip,
      // Opens below the button so the header title stays readable.
      position: PopupMenuPosition.under,
      icon: Icon(icon),
      style: IconButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: Colors.white.withValues(alpha: 0.18),
        disabledForegroundColor: Colors.white.withValues(alpha: 0.45),
        disabledBackgroundColor: Colors.white.withValues(alpha: 0.08),
      ),
      onSelected: onSelected,
      itemBuilder: (_) => items,
    );
  }
}

/// Wave that continues the header into the scrolling content.
class DbtHeaderWave extends StatelessWidget {
  const DbtHeaderWave({super.key});

  static const height = 76.0;

  @override
  Widget build(BuildContext context) {
    return const ClipPath(
      clipper: DashboardWaveClipper(),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: DecoratedBox(
          decoration: BoxDecoration(gradient: dashboardHeaderGradient),
        ),
      ),
    );
  }
}

/// Header wave with a loading spinner centred below it.
class DbtLoadingBody extends StatelessWidget {
  const DbtLoadingBody({super.key, this.message});

  final String? message;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned(top: 0, left: 0, right: 0, child: DbtHeaderWave()),
        Positioned.fill(child: LoadingIndicator(message: message)),
      ],
    );
  }
}

/// Rounded surface card with the dashboard card's border and soft shadow.
class DbtCard extends StatelessWidget {
  const DbtCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  static const _radius = BorderRadius.all(Radius.circular(20));

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: _radius,
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: AppColors.brandDarkBlue.withValues(alpha: 0.08),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
      ),
      child: Material(
        color: theme.colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: _radius,
          side: BorderSide(
            color: theme.colorScheme.outlineVariant.withValues(
              alpha: isDark ? 0.5 : 0.35,
            ),
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

/// Small tinted icon tile used in section titles and stat blocks.
class DbtIconTile extends StatelessWidget {
  const DbtIconTile({
    super.key,
    required this.icon,
    required this.color,
    this.size = 36,
  });

  final IconData icon;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.32),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.withValues(alpha: isDark ? 0.34 : 0.22),
            color.withValues(alpha: isDark ? 0.18 : 0.10),
          ],
        ),
      ),
      child: Icon(icon, color: color, size: size * 0.55),
    );
  }
}
