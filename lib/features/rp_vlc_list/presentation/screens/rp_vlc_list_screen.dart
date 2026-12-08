import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../dbt_entry/presentation/providers/dbt_register_providers.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_record_widgets.dart';
import '../../data/models/rp_vlc_models.dart';
import '../providers/rp_vlc_providers.dart';

/// Native `ActRPVLCList` — type R home: from-date → payment cycle → VLC list → DBT Register.
class RpVlcListScreen extends ConsumerWidget {
  const RpVlcListScreen({super.key});

  Future<void> _pickFrom(BuildContext context, WidgetRef ref) async {
    final state = ref.read(rpVlcListControllerProvider);
    final initial = AppDateUtils.tryParseApi(state.fromDate) ?? DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(initial.year - 2),
      lastDate: DateTime(initial.year + 1),
    );
    if (picked != null) {
      await ref.read(rpVlcListControllerProvider.notifier).setFromDate(picked);
    }
  }

  Future<void> _logout(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.logout),
        content: Text(l10n.logoutConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.logout),
          ),
        ],
      ),
    );
    if (ok == true) {
      await ref.read(loginControllerProvider.notifier).logout();
      if (context.mounted) context.goNamed(RouteNames.login);
    }
  }

  void _openRegister(BuildContext context, WidgetRef ref, RpVlcItem item) {
    final prefs = ref.read(prefsServiceProvider);
    final state = ref.read(rpVlcListControllerProvider);
    final code = item.vlcCodeUploader ?? item.vlcCode ?? '';
    final name = item.vlcName ?? '';
    if (code.isEmpty) return;
    context.pushNamed(
      RouteNames.dbtRegister,
      extra: DbtRegisterArgs(
        vlcCode: code,
        vlcName: name,
        mccCode: prefs.mccCode,
        initialFromDate: state.fromDate,
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(rpVlcListControllerProvider);

    ref.listen<RpVlcListState>(rpVlcListControllerProvider, (prev, next) {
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
              title: l10n.rpVlcList,
              actions: [
                DbtHeaderAction(
                  icon: Icons.logout,
                  tooltip: l10n.logout,
                  onPressed: () => _logout(context, ref),
                ),
              ],
            ),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: LoadingOverlay(
                  isLoading: state.isBusy,
                  child: CustomScrollView(
                    slivers: [
                      SliverToBoxAdapter(
                        child: Stack(
                          children: [
                            const Positioned(
                              top: 0,
                              left: 0,
                              right: 0,
                              child: DbtHeaderWave(),
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
                              child: DbtCentered(
                                child: DbtCard(
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: DbtFieldTile(
                                          icon: Icons.calendar_month_outlined,
                                          label: l10n.fromDate,
                                          value: state.fromDate,
                                          placeholder: l10n.select,
                                          onTap: () => _pickFrom(context, ref),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: DbtFieldTile(
                                          icon: Icons.event_available_outlined,
                                          label: l10n.toDate,
                                          value: state.toDate,
                                          placeholder: l10n.select,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (state.items.isEmpty && !state.isBusy)
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: DbtEmptyState(message: l10n.noDataFound),
                        )
                      else if (state.items.isNotEmpty) ...[
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
                            child: DbtCentered(
                              child: DbtSectionTitle(
                                title: l10n.records,
                                count: '${state.items.length}',
                              ),
                            ),
                          ),
                        ),
                        SliverPadding(
                          padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                          sliver: SliverList.separated(
                            itemCount: state.items.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 10),
                            itemBuilder: (context, index) {
                              final item = state.items[index];
                              return DbtCentered(
                                child: _VlcCard(
                                  item: item,
                                  l10n: l10n,
                                  onTap: () =>
                                      _openRegister(context, ref, item),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                      SliverPadding(
                        padding: EdgeInsets.only(
                          bottom: 24 + MediaQuery.paddingOf(context).bottom,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VlcCard extends StatelessWidget {
  const _VlcCard({required this.item, required this.l10n, required this.onTap});

  final RpVlcItem item;
  final AppLocalizations l10n;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final code = item.vlcCodeUploader ?? item.vlcCode ?? '';
    return DbtRecordCard(
      icon: Icons.storefront_outlined,
      color: const Color(0xFF1E88E5),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DbtRecordTitle('${item.vlcName ?? ''} [$code]'),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              DbtValuePill(label: l10n.qty, value: item.qty ?? '-'),
              DbtValuePill(label: 'Reco', value: item.recoQty ?? '-'),
              DbtValuePill(label: 'Diff', value: item.diffQty ?? '-'),
              DbtValuePill(
                label: l10n.farmerCount,
                value: item.noOfFarmer ?? '-',
              ),
            ],
          ),
        ],
      ),
    );
  }
}
