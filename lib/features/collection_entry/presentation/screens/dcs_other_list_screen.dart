import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_record_widgets.dart';
import '../../data/models/collection_entry_models.dart';
import '../providers/dcs_other_list_providers.dart';

/// Native `DCSListActivity` — pick other BMC DCS to add on collection entry.
class DcsOtherListScreen extends ConsumerStatefulWidget {
  const DcsOtherListScreen({super.key});

  @override
  ConsumerState<DcsOtherListScreen> createState() => _DcsOtherListScreenState();
}

class _DcsOtherListScreenState extends ConsumerState<DcsOtherListScreen> {
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _pick(VlcListOtherItem item) {
    final code = (item.vlcCode ?? '').trim();
    if (code.isEmpty) return;
    context.pop(
      DcsOtherPickResult(
        vlcCode: code,
        vlcCodeUploader: (item.vlcCodeUploader ?? '').trim(),
        vlcName: (item.vlcName ?? '').trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(dcsOtherListControllerProvider);
    final controller = ref.read(dcsOtherListControllerProvider.notifier);

    ref.listen<DcsOtherListState>(dcsOtherListControllerProvider, (prev, next) {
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
            DbtScreenHeader(title: l10n.dcsListTitle),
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
                                  child: TextField(
                                    controller: _search,
                                    decoration: InputDecoration(
                                      hintText: l10n.searchVlc,
                                      prefixIcon: const Icon(Icons.search),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                    ),
                                    onChanged: controller.setSearchQuery,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (state.filtered.isEmpty)
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: state.isBusy
                              ? const SizedBox.shrink()
                              : DbtEmptyState(message: l10n.noDcsFound),
                        )
                      else
                        SliverPadding(
                          padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                          sliver: SliverList.separated(
                            itemCount: state.filtered.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 10),
                            itemBuilder: (context, index) {
                              final item = state.filtered[index];
                              final name =
                                  item.vlcName?.trim().isNotEmpty == true
                                  ? item.vlcName!
                                  : l10n.na;
                              final code =
                                  item.vlcCodeUploader?.trim().isNotEmpty ==
                                      true
                                  ? item.vlcCodeUploader!
                                  : l10n.na;
                              return DbtCentered(
                                child: DbtRecordCard(
                                  icon: Icons.warehouse_outlined,
                                  color: const Color(0xFF1E88E5),
                                  onTap: () => _pick(item),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      DbtRecordTitle(name),
                                      const SizedBox(height: 4),
                                      DbtRecordDetail(
                                        icon: Icons.tag_outlined,
                                        text: code,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      SliverPadding(
                        padding: EdgeInsets.only(
                          bottom: 20 + MediaQuery.paddingOf(context).bottom,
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
