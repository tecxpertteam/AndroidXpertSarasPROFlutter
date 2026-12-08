import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/dashboard_menu_item.dart';

/// Brand gradient shared by the pinned header and the scrolling wave below it.
///
/// Horizontal on purpose: the pinned header and the wave are separate widgets
/// stacked vertically, so a left-to-right gradient keeps the seam invisible.
const dashboardHeaderGradient = LinearGradient(
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
  colors: [AppColors.brandBlue, Color(0xFF0A55A8)],
);

/// Native `activity_dash_board` header: title, vendor name, actions and tabs
/// on the blue `home_header` background.
class DashboardHeader extends StatelessWidget {
  const DashboardHeader({
    super.key,
    required this.title,
    required this.userInitial,
    required this.profileTooltip,
    required this.notificationsTooltip,
    required this.onProfileTap,
    required this.onNotificationsTap,
    required this.menu,
    required this.tabs,
    required this.selectedTab,
    required this.tabLabel,
    required this.onTabSelected,
    this.subtitle,
    this.notice,
  });

  final String title;
  final String? subtitle;
  final String userInitial;
  final String profileTooltip;
  final String notificationsTooltip;
  final VoidCallback onProfileTap;
  final VoidCallback onNotificationsTap;

  /// Overflow menu button (language, settings, customer care, logout).
  final Widget menu;

  /// Optional notice strip (native red marquee) shown above the tabs.
  final Widget? notice;

  final List<DashboardTab> tabs;
  final DashboardTab selectedTab;
  final String Function(DashboardTab tab) tabLabel;
  final ValueChanged<DashboardTab> onTabSelected;

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;
    final textTheme = Theme.of(context).textTheme;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Bleeds under the scrolling wave below so anti-aliasing never shows
        // a hairline where the two blue areas meet.
        const Positioned(
          left: 0,
          right: 0,
          bottom: -2,
          height: 4,
          child: DecoratedBox(
            decoration: BoxDecoration(gradient: dashboardHeaderGradient),
          ),
        ),
        _buildBar(topInset, textTheme),
      ],
    );
  }

  Widget _buildBar(double topInset, TextTheme textTheme) {
    return DecoratedBox(
      decoration: const BoxDecoration(gradient: dashboardHeaderGradient),
      // Transparent Material so ink splashes paint above the gradient.
      child: Material(
        type: MaterialType.transparency,
        child: Padding(
          padding: EdgeInsets.only(top: topInset),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 6, 12),
                child: Row(
                  children: [
                    _ProfileAvatar(
                      initial: userInitial,
                      tooltip: profileTooltip,
                      onTap: onProfileTap,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.titleLarge?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              height: 1.15,
                            ),
                          ),
                          if (subtitle != null && subtitle!.isNotEmpty) ...[
                            const SizedBox(height: 2),
                            Text(
                              subtitle!,
                              maxLines: 1,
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
                    const SizedBox(width: 4),
                    IconButton(
                      tooltip: notificationsTooltip,
                      onPressed: onNotificationsTap,
                      color: Colors.white,
                      icon: const Icon(Icons.notifications_none_rounded),
                    ),
                    IconTheme.merge(
                      data: const IconThemeData(color: Colors.white),
                      child: menu,
                    ),
                  ],
                ),
              ),
              ?notice,
              if (tabs.length > 1)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: _HeaderTabs(
                    tabs: tabs,
                    selected: selectedTab,
                    label: tabLabel,
                    onSelected: onTabSelected,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileAvatar extends StatelessWidget {
  const _ProfileAvatar({
    required this.initial,
    required this.tooltip,
    required this.onTap,
  });

  final String initial;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.white.withValues(alpha: 0.18),
        shape: CircleBorder(
          side: BorderSide(
            color: Colors.white.withValues(alpha: 0.7),
            width: 1.5,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox.square(
            dimension: 44,
            child: Center(
              child: Text(
                initial,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Entity / Report / Masters switcher with a sliding white pill.
class _HeaderTabs extends StatelessWidget {
  const _HeaderTabs({
    required this.tabs,
    required this.selected,
    required this.label,
    required this.onSelected,
  });

  final List<DashboardTab> tabs;
  final DashboardTab selected;
  final String Function(DashboardTab tab) label;
  final ValueChanged<DashboardTab> onSelected;

  static IconData _icon(DashboardTab tab) => switch (tab) {
    DashboardTab.entry => Icons.edit_note_rounded,
    DashboardTab.report => Icons.insert_chart_outlined_rounded,
    DashboardTab.masters => Icons.folder_shared_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final index = tabs.indexOf(selected).clamp(0, tabs.length - 1);
    // -1 (first) … 1 (last) so the pill lines up with its segment.
    final alignX = tabs.length == 1 ? 0.0 : -1 + 2 * index / (tabs.length - 1);

    return Container(
      height: 46,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          AnimatedAlign(
            alignment: Alignment(alignX, 0),
            duration: const Duration(milliseconds: 240),
            curve: Curves.easeOutCubic,
            child: FractionallySizedBox(
              widthFactor: 1 / tabs.length,
              heightFactor: 1,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.12),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Row(
            children: [
              for (final tab in tabs)
                Expanded(
                  child: _TabSegment(
                    icon: _icon(tab),
                    label: label(tab),
                    selected: tab == selected,
                    onTap: () => onSelected(tab),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TabSegment extends StatelessWidget {
  const _TabSegment({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.brandBlue : Colors.white;
    // Start from the theme style so the label keeps the app font.
    final baseStyle =
        Theme.of(context).textTheme.labelLarge ?? const TextStyle();
    return Semantics(
      button: true,
      selected: selected,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 18, color: color),
                  const SizedBox(width: 6),
                  AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 200),
                    style: baseStyle.copyWith(
                      color: color,
                      fontSize: 14.5,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                    ),
                    child: Text(label, maxLines: 1),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Wavy bottom edge of the native `home_header` artwork.
class DashboardWaveClipper extends CustomClipper<Path> {
  const DashboardWaveClipper();

  @override
  Path getClip(Size size) {
    final w = size.width;
    final h = size.height;
    return Path()
      ..lineTo(0, h * 0.70)
      ..quadraticBezierTo(w * 0.25, h * 1.02, w * 0.5, h * 0.80)
      ..quadraticBezierTo(w * 0.75, h * 0.58, w, h * 0.78)
      ..lineTo(w, 0)
      ..close();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
