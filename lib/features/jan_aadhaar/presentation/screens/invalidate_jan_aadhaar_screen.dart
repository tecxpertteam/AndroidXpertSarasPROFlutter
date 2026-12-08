import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_farmer_picker_sheet.dart';
import '../providers/jan_aadhaar_providers.dart';

class InvalidateJanAadhaarScreen extends ConsumerWidget {
  const InvalidateJanAadhaarScreen({super.key});

  Future<void> _pickFarmer(
    BuildContext context,
    InvalidateJanState state,
    InvalidateJanController controller,
  ) async {
    final l10n = AppLocalizations.of(context);
    final farmers = state.farmers.where((f) => (f.mpCode ?? '').isNotEmpty);
    final picked = await showDbtOptionPicker<String>(
      context: context,
      title: l10n.verifiedFarmer,
      searchHint: l10n.search,
      emptyText: l10n.noRecordFound,
      selected: state.selectedMpCode,
      icon: Icons.person_outline,
      options: [
        for (final farmer in farmers)
          DbtPickerOption(
            value: farmer.mpCode!,
            title:
                '${farmer.mpName ?? ''} '
                '[${farmer.mpCodeVlcUploader ?? farmer.mpCode}]',
            searchTerms: [
              farmer.mpName ?? '',
              farmer.mpCodeVlcUploader ?? '',
              farmer.mpCode ?? '',
            ],
          ),
      ],
    );
    if (picked != null) controller.selectFarmer(picked);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(invalidateJanControllerProvider);
    final controller = ref.read(invalidateJanControllerProvider.notifier);
    final prefs = ref.watch(prefsServiceProvider);
    final selected = state.farmers
        .where((f) => f.mpCode == state.selectedMpCode)
        .firstOrNull;
    final farmerTitle = selected == null
        ? ''
        : '${selected.mpName ?? ''} '
              '[${selected.mpCodeVlcUploader ?? selected.mpCode}]';

    ref.listen<InvalidateJanState>(invalidateJanControllerProvider, (
      prev,
      next,
    ) {
      if (next.message != null && next.message != prev?.message) {
        context.showSnackBar(next.message!, isError: next.isError);
      }
    });

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        body: Column(
          children: [
            DbtScreenHeader(
              title: l10n.menuInvalidateJanAadhaar,
              subtitle: '${prefs.vendorName} [${prefs.vlcCodeUploader}]',
            ),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: LoadingOverlay(
                  isLoading: state.isBusy,
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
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
                              child: DbtSectionCard(
                                icon: Icons.gpp_bad_outlined,
                                color: const Color(0xFFC62828),
                                title: l10n.verifiedFarmer,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    DbtSelectorTile(
                                      selected: farmerTitle.trim().isNotEmpty,
                                      title: farmerTitle.trim(),
                                      placeholder: l10n.select,
                                      onTap: () => _pickFarmer(
                                        context,
                                        state,
                                        controller,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      l10n.invalidateHint,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            color: Theme.of(
                                              context,
                                            ).colorScheme.onSurfaceVariant,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: DbtActionBar(
          child: DbtPrimaryButton(
            label: l10n.invalidate,
            icon: Icons.gpp_bad_outlined,
            onPressed: state.isBusy ? null : controller.submit,
          ),
        ),
      ),
    );
  }
}
