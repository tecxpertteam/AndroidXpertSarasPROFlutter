import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../l10n/dashboard_labels.dart';
import '../../domain/entities/dashboard_menu_item.dart';

/// Native dashboard card (white rounded card, artwork, bold dark-blue label)
/// with a per-module accent colour in place of the native bitmap artwork.
class DashboardMenuCard extends StatelessWidget {
  const DashboardMenuCard({super.key, required this.item, required this.onTap});

  final DashboardMenuItem item;
  final VoidCallback onTap;

  static const _accents = <Color>[
    Color(0xFF1E88E5), // blue
    Color(0xFF00A99D), // teal
    Color(0xFFF57C00), // orange
    Color(0xFF7E57C2), // purple
    Color(0xFFE5486B), // rose
    Color(0xFF43A047), // green
    Color(0xFF3F51B5), // indigo
    Color(0xFFE0A100), // amber
  ];

  static const _radius = BorderRadius.all(Radius.circular(20));

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accent = _accents[item.id.index % _accents.length];
    final title = dashboardModuleLabel(AppLocalizations.of(context), item.id);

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
        child: InkWell(
          onTap: onTap,
          splashColor: accent.withValues(alpha: 0.12),
          highlightColor: accent.withValues(alpha: 0.06),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Soft accent bubble in the corner.
              Positioned(
                top: -26,
                right: -26,
                child: Container(
                  height: 84,
                  width: 84,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: isDark ? 0.12 : 0.08),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 16, 12, 12),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 56,
                        width: 56,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              accent.withValues(alpha: isDark ? 0.34 : 0.22),
                              accent.withValues(alpha: isDark ? 0.18 : 0.10),
                            ],
                          ),
                        ),
                        child: Icon(item.icon, color: accent, size: 30),
                      ),
                      const SizedBox(height: 12),
                      Flexible(
                        child: Text(
                          title,
                          textAlign: TextAlign.center,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: isDark
                                ? theme.colorScheme.onSurface
                                : AppColors.brandDarkBlue,
                            fontWeight: FontWeight.w700,
                            height: 1.2,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
