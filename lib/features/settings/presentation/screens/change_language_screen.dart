import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/l10n/locale_provider.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_record_widgets.dart';

/// Persists language like native ChangeLanguageActivity (PREF_LANGUAGE).
class ChangeLanguageScreen extends ConsumerWidget {
  const ChangeLanguageScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final selected = ref.watch(appLocaleProvider).languageCode;

    Future<void> select(String code) async {
      await ref.read(appLocaleProvider.notifier).setLanguageCode(code);
      if (!context.mounted) return;
      // Use explicit strings — MaterialApp locale may not rebuild this
      // route's Localizations yet when the snackbar is shown.
      context.showSnackBar(
        code == 'hi' ? l10n.languageSetHindi : l10n.languageSetEnglish,
      );
      context.pop();
    }

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        body: Column(
          children: [
            DbtScreenHeader(title: l10n.changeLanguage),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: ListView(
                  padding: EdgeInsets.fromLTRB(
                    16,
                    4,
                    16,
                    20 + MediaQuery.paddingOf(context).bottom,
                  ),
                  children: [
                    Stack(
                      children: [
                        const Positioned(
                          top: 0,
                          left: 0,
                          right: 0,
                          child: DbtHeaderWave(),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: DbtCentered(
                            child: Column(
                              children: [
                                _LanguageCard(
                                  selected: selected == 'en',
                                  title: l10n.english,
                                  subtitle: l10n.defaultLabel,
                                  onTap: () => select('en'),
                                ),
                                const SizedBox(height: 10),
                                _LanguageCard(
                                  selected: selected == 'hi',
                                  title: l10n.hindi,
                                  subtitle: 'Hindi',
                                  onTap: () => select('hi'),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LanguageCard extends StatelessWidget {
  const _LanguageCard({
    required this.selected,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final bool selected;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    return DbtRecordCard(
      icon: selected ? Icons.radio_button_checked : Icons.radio_button_off,
      color: selected ? accent : const Color(0xFF1E88E5),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DbtRecordTitle(title),
          const SizedBox(height: 4),
          DbtRecordDetail(icon: Icons.language_outlined, text: subtitle),
        ],
      ),
    );
  }
}
