import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routes/route_names.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_record_widgets.dart';
import '../../data/models/vlc_zone_list_models.dart';
import '../providers/vlc_zone_list_providers.dart';

/// Native `VLCZoneListActivity` — opened from Zone Report.
class VlcZoneListScreen extends ConsumerStatefulWidget {
  const VlcZoneListScreen({super.key});

  @override
  ConsumerState<VlcZoneListScreen> createState() => _VlcZoneListScreenState();
}

class _VlcZoneListScreenState extends ConsumerState<VlcZoneListScreen> {
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _openProfile(VlcZoneListItem item) {
    final l10n = AppLocalizations.of(context);
    final code = (item.vlcCodeUploader ?? '').trim();
    if (code.isEmpty || code.toUpperCase() == 'N/A') {
      context.showSnackBar(l10n.noProfileData, isError: true);
      return;
    }
    context.pushNamed(RouteNames.dcsProfile, queryParameters: {'vlc': code});
  }

  String _shown(String? value, String fallback) {
    final text = value?.trim() ?? '';
    return text.isEmpty ? fallback : text;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(vlcZoneListControllerProvider);
    final controller = ref.read(vlcZoneListControllerProvider.notifier);

    ref.listen<VlcZoneListState>(vlcZoneListControllerProvider, (prev, next) {
      if (next.message != null && next.message != prev?.message) {
        context.showSnackBar(next.message!, isError: next.isError);
      }
    });

    final showEmpty = state.filteredItems.isEmpty && !state.isBusy;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        body: Column(
          children: [
            DbtScreenHeader(title: l10n.vlcZoneList),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: LoadingOverlay(
                  isLoading: state.isBusy,
                  child: CustomScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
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
                                  child: TextField(
                                    controller: _search,
                                    decoration: InputDecoration(
                                      hintText: l10n.search,
                                      prefixIcon: const Icon(Icons.search),
                                      isDense: true,
                                    ),
                                    onChanged: controller.setSearchQuery,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (showEmpty)
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: DbtEmptyState(message: l10n.noDataFound),
                        )
                      else if (state.filteredItems.isNotEmpty) ...[
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
                            child: DbtCentered(
                              child: DbtSectionTitle(
                                title: l10n.records,
                                count: '${state.filteredItems.length}',
                              ),
                            ),
                          ),
                        ),
                        SliverPadding(
                          padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                          sliver: SliverList.separated(
                            itemCount: state.filteredItems.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 10),
                            itemBuilder: (context, index) {
                              final item = state.filteredItems[index];
                              return DbtCentered(
                                child: DbtRecordCard(
                                  icon: Icons.storefront_outlined,
                                  color: const Color(0xFF1E88E5),
                                  onTap: () => _openProfile(item),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      DbtRecordTitle(
                                        _shown(item.vlcName, l10n.na),
                                      ),
                                      const SizedBox(height: 8),
                                      Wrap(
                                        spacing: 8,
                                        runSpacing: 8,
                                        children: [
                                          DbtValuePill(
                                            label: l10n.code,
                                            value: _shown(
                                              item.vlcCodeUploader,
                                              l10n.na,
                                            ),
                                          ),
                                          DbtValuePill(
                                            label: l10n.bmcMcc,
                                            value: _shown(
                                              item.mccName,
                                              l10n.na,
                                            ),
                                          ),
                                          DbtValuePill(
                                            label: l10n.zone,
                                            value: _shown(
                                              item.zoneName,
                                              l10n.na,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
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
