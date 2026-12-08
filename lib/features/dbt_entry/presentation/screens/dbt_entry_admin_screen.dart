import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routes/route_names.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/dbt_admin_models.dart';
import '../providers/approved_dbt_providers.dart';
import '../providers/dbt_admin_providers.dart';
import '../providers/dbt_entry_providers.dart';
import '../providers/dbt_register_providers.dart';
import '../widgets/dbt_entry_chrome.dart';
import '../widgets/dbt_entry_form_widgets.dart';
import '../widgets/dbt_record_widgets.dart';

class DbtEntryAdminScreen extends ConsumerStatefulWidget {
  const DbtEntryAdminScreen({super.key, required this.args});

  final DbtAdminArgs args;

  @override
  ConsumerState<DbtEntryAdminScreen> createState() =>
      _DbtEntryAdminScreenState();
}

class _DbtEntryAdminScreenState extends ConsumerState<DbtEntryAdminScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _handleNav(DbtAdminNavEvent event) {
    switch (event.target) {
      case DbtAdminNavTarget.approvedBulk:
        context.pushNamed(
          RouteNames.approvedDbtEntry,
          extra: ApprovedDbtArgs(
            isFrom: '1',
            vlcCode: event.vlcCode,
            vlcName: event.vlcName,
            mccCode: event.mccCode,
          ),
        );
      case DbtAdminNavTarget.dbtEntry:
        context.pushNamed(
          RouteNames.dbtEntry,
          extra: DbtEntryArgs(
            vlcCode: event.vlcCode,
            vlcName: event.vlcName,
            mccCode: event.mccCode,
          ),
        );
      case DbtAdminNavTarget.dbtRegister:
        context.pushNamed(
          RouteNames.dbtRegister,
          extra: DbtRegisterArgs(
            vlcCode: event.vlcCode,
            vlcName: event.vlcName,
            mccCode: event.mccCode,
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final args = widget.args;
    final state = ref.watch(dbtAdminControllerProvider(args));
    final controller = ref.read(dbtAdminControllerProvider(args).notifier);

    ref.listen<DbtAdminState>(dbtAdminControllerProvider(args), (prev, next) {
      if (next.message != null && next.message != prev?.message) {
        context.showSnackBar(next.message!, isError: next.isError);
      }
      if (next.navEvent != null && next.navEvent != prev?.navEvent) {
        final event = next.navEvent!;
        controller.clearNav();
        _handleNav(event);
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
            DbtScreenHeader(title: args.toolbarName),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: state.isLoading
                    ? DbtLoadingBody(message: l10n.loadingVlcList)
                    : LoadingOverlay(
                        isLoading: state.isResolving,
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
                                    padding: const EdgeInsets.fromLTRB(
                                      16,
                                      4,
                                      16,
                                      0,
                                    ),
                                    child: DbtCentered(
                                      child: DbtCard(
                                        child: TextField(
                                          controller: _searchController,
                                          decoration: InputDecoration(
                                            hintText: l10n.searchVlc,
                                            prefixIcon: const Icon(
                                              Icons.search,
                                            ),
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                            ),
                                          ),
                                          onChanged: controller.search,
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
                                child: DbtEmptyState(message: l10n.noVlcFound),
                              )
                            else ...[
                              SliverToBoxAdapter(
                                child: Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                    16,
                                    20,
                                    16,
                                    0,
                                  ),
                                  child: DbtCentered(
                                    child: DbtSectionTitle(
                                      title: l10n.records,
                                      count: '${state.filtered.length}',
                                    ),
                                  ),
                                ),
                              ),
                              SliverPadding(
                                padding: const EdgeInsets.fromLTRB(
                                  16,
                                  10,
                                  16,
                                  0,
                                ),
                                sliver: SliverList.separated(
                                  itemCount: state.filtered.length,
                                  separatorBuilder: (_, _) =>
                                      const SizedBox(height: 10),
                                  itemBuilder: (context, index) {
                                    final item = state.filtered[index];
                                    return DbtCentered(
                                      child: _VlcTile(
                                        item: item,
                                        onTap: () =>
                                            controller.onVlcSelected(item),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                            SliverPadding(
                              padding: EdgeInsets.only(
                                bottom:
                                    20 + MediaQuery.paddingOf(context).bottom,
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

class _VlcTile extends StatelessWidget {
  const _VlcTile({required this.item, required this.onTap});

  final VlcDataItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final name = (item.vlcName ?? '').trim().isEmpty
        ? l10n.na
        : item.vlcName!.trim();
    final code = (item.vlcCodeUploader ?? '').trim();

    return DbtRecordCard(
      icon: Icons.storefront_outlined,
      color: const Color(0xFF1E88E5),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DbtRecordTitle(name),
          if (code.isNotEmpty) ...[
            const SizedBox(height: 4),
            DbtRecordDetail(icon: Icons.tag_outlined, text: code),
          ],
        ],
      ),
    );
  }
}
