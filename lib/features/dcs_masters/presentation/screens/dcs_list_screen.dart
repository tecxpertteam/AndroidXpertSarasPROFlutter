import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routes/route_names.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/data/models/dbt_admin_models.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_record_widgets.dart';
import '../providers/dcs_masters_providers.dart';

class DcsListScreen extends ConsumerStatefulWidget {
  const DcsListScreen({super.key});

  @override
  ConsumerState<DcsListScreen> createState() => _DcsListScreenState();
}

class _DcsListScreenState extends ConsumerState<DcsListScreen> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(dcsListControllerProvider.notifier).load();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _openEdit(VlcDataItem item) async {
    await context.pushNamed(
      RouteNames.dcsEdit,
      extra: DcsEditArgs(
        vlcCode: item.vlcCodeUploader ?? item.vlcCode ?? '',
        vlcName: item.vlcName ?? '',
      ),
    );
    if (mounted) {
      ref.read(dcsListControllerProvider.notifier).load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(dcsListControllerProvider);
    final controller = ref.read(dcsListControllerProvider.notifier);

    ref.listen<DcsListState>(dcsListControllerProvider, (prev, next) {
      if (next.message != null && next.message != prev?.message) {
        context.showSnackBar(next.message!, isError: next.isError);
      }
    });

    final list = CustomScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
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
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: l10n.searchByCodeOrName,
                        prefixIcon: const Icon(Icons.search),
                        isDense: true,
                      ),
                      onChanged: controller.search,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (state.visible.isEmpty && !state.isLoading)
          SliverFillRemaining(
            hasScrollBody: false,
            child: DbtEmptyState(message: l10n.noRecordFound),
          )
        else if (state.visible.isNotEmpty) ...[
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
              child: DbtCentered(
                child: DbtSectionTitle(
                  title: l10n.records,
                  count: '${state.visible.length}',
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
            sliver: SliverList.separated(
              itemCount: state.visible.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final item = state.visible[index];
                final code = item.vlcCodeUploader ?? item.vlcCode ?? '';
                final mcc = item.mccName ?? '';
                return DbtCentered(
                  child: DbtRecordCard(
                    icon: Icons.storefront_outlined,
                    color: const Color(0xFF1E88E5),
                    onTap: () => _openEdit(item),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        DbtRecordTitle(item.vlcName ?? ''),
                        if (code.isNotEmpty || mcc.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          DbtRecordDetail(
                            icon: Icons.tag_outlined,
                            text: [
                              if (code.isNotEmpty) code,
                              if (mcc.isNotEmpty) mcc,
                            ].join(' · '),
                          ),
                        ],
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
            bottom: 20 + MediaQuery.paddingOf(context).bottom,
          ),
        ),
      ],
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        body: Column(
          children: [
            DbtScreenHeader(title: l10n.menuUpdateDcsMasters),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: LoadingOverlay(
                  isLoading: state.isLoading,
                  child: state.visible.isEmpty
                      ? list
                      : RefreshIndicator(
                          onRefresh: controller.load,
                          child: list,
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
