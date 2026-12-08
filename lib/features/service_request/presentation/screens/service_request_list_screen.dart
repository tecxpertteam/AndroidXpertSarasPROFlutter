import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_record_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_register_filters.dart';
import '../../data/models/service_request_models.dart';
import '../providers/service_request_providers.dart';

class ServiceRequestListScreen extends ConsumerWidget {
  const ServiceRequestListScreen({super.key});

  Future<void> _openForm(
    BuildContext context,
    WidgetRef ref, {
    required ServiceRequestFormArgs args,
  }) async {
    await context.pushNamed(RouteNames.serviceRequestForm, extra: args);
    if (context.mounted) {
      await ref
          .read(serviceRequestListControllerProvider.notifier)
          .loadRegister();
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(serviceRequestListControllerProvider);
    final controller = ref.read(serviceRequestListControllerProvider.notifier);
    final prefs = ref.watch(prefsServiceProvider);

    ref.listen<ServiceRequestListState>(serviceRequestListControllerProvider, (
      prev,
      next,
    ) {
      if (next.message != null && next.message != prev?.message) {
        context.showSnackBar(next.message!, isError: next.isError);
      }
    });

    // White status-bar icons over the blue header, as on the dashboard.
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
              title: l10n.menuServiceRequest,
              subtitle: '${prefs.vendorName} [${prefs.vlcCodeUploader}]',
              actions: [
                DbtHeaderAction(
                  icon: Icons.add_rounded,
                  tooltip: l10n.add,
                  onPressed: () => _openForm(
                    context,
                    ref,
                    args: const ServiceRequestFormArgs(isFrom: 'plus'),
                  ),
                ),
              ],
            ),
            Expanded(
              // Status-bar inset is already applied by the header.
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: state.isLoading
                    ? const DbtLoadingBody()
                    : LoadingOverlay(
                        isLoading: state.isBusy,
                        child: _buildBody(
                          context,
                          ref,
                          l10n,
                          state,
                          controller,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    ServiceRequestListState state,
    ServiceRequestListController controller,
  ) {
    return CustomScrollView(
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        DbtDateRangeRow(
                          fromDate: state.fromDate,
                          toDate: state.toDate,
                          onFromPicked: controller.setFromDate,
                          onToPicked: controller.setToDate,
                        ),
                        const SizedBox(height: 12),
                        DbtFarmerFilterTile(
                          farmers: state.farmers,
                          selectedCode: state.selectedMpCode,
                          onSelected: controller.selectFarmer,
                        ),
                        const SizedBox(height: 14),
                        DbtPrimaryButton(
                          label: l10n.search,
                          icon: Icons.search_rounded,
                          onPressed: state.isBusy
                              ? null
                              : controller.loadRegister,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (state.rows.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            // Nothing is shown while a search is still running.
            child: state.isBusy
                ? const SizedBox.shrink()
                : DbtEmptyState(message: l10n.noRecordFound),
          )
        else ...[
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
              child: DbtCentered(
                child: DbtSectionTitle(
                  title: l10n.records,
                  count: '${state.rows.length}',
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
            sliver: SliverList.separated(
              itemCount: state.rows.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final row = state.rows[index];
                return DbtCentered(
                  child: _RequestCard(
                    row: row,
                    onTap: () => _openForm(
                      context,
                      ref,
                      args: ServiceRequestFormArgs(
                        isFrom: 'click',
                        docCode: row.docCode ?? '',
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
        // Clears the gesture bar at the bottom of the screen.
        SliverPadding(
          padding: EdgeInsets.only(
            bottom: 20 + MediaQuery.paddingOf(context).bottom,
          ),
        ),
      ],
    );
  }
}

/// One service request: farmer, service type, society, date and doc number.
class _RequestCard extends StatelessWidget {
  const _RequestCard({required this.row, required this.onTap});

  final ServiceRequestRow row;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final type = (row.type ?? '').trim();
    final society = (row.vlcName ?? '').trim();
    final docCode = (row.docCode ?? '').trim();

    return DbtRecordCard(
      icon: Icons.support_agent_outlined,
      color: const Color(0xFF7E57C2),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DbtRecordTitle('${row.mpName ?? ''} [${row.mpCode ?? ''}]'),
          if (type.isNotEmpty) ...[
            const SizedBox(height: 6),
            DbtRecordDetail(icon: Icons.build_outlined, text: type),
          ],
          if (society.isNotEmpty) ...[
            const SizedBox(height: 4),
            DbtRecordDetail(icon: Icons.storefront_outlined, text: society),
          ],
          const SizedBox(height: 6),
          DbtRecordFooter(
            children: [
              DbtRecordDetail(
                icon: Icons.calendar_today_outlined,
                text: row.docDate ?? '',
                shrink: true,
              ),
              if (docCode.isNotEmpty)
                DbtValuePill(label: l10n.docNo, value: docCode),
            ],
          ),
        ],
      ),
    );
  }
}
