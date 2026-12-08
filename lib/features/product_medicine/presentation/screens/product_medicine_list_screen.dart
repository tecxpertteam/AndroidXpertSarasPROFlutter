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
import '../../data/models/product_medicine_models.dart';
import '../../domain/sale_request_kind.dart';
import '../providers/product_medicine_providers.dart';

/// Register of Product/Medicine requests, or of Farmer Sales, depending on
/// [kind].
class ProductMedicineListScreen extends ConsumerWidget {
  const ProductMedicineListScreen({
    super.key,
    this.kind = SaleRequestKind.productMedicine,
  });

  final SaleRequestKind kind;

  Future<void> _openForm(
    BuildContext context,
    WidgetRef ref, {
    required ProductMedicineFormArgs args,
  }) async {
    final route = kind == SaleRequestKind.farmerSale
        ? RouteNames.farmerSaleForm
        : RouteNames.productMedicineForm;
    await context.pushNamed(route, extra: args);
    if (context.mounted) {
      await ref
          .read(productMedicineListControllerProvider(kind).notifier)
          .loadRegister();
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(productMedicineListControllerProvider(kind));
    final controller = ref.read(
      productMedicineListControllerProvider(kind).notifier,
    );
    final prefs = ref.watch(prefsServiceProvider);

    ref.listen<ProductMedicineListState>(
      productMedicineListControllerProvider(kind),
      (prev, next) {
        if (next.message != null && next.message != prev?.message) {
          context.showSnackBar(next.message!, isError: next.isError);
        }
      },
    );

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
              title: kind == SaleRequestKind.farmerSale
                  ? l10n.menuFarmerSale
                  : l10n.menuProductMedicine,
              subtitle: '${prefs.vendorName} [${prefs.vlcCodeUploader}]',
              actions: [
                DbtHeaderAction(
                  icon: Icons.add_rounded,
                  tooltip: l10n.add,
                  onPressed: () => _openForm(
                    context,
                    ref,
                    args: ProductMedicineFormArgs(isFrom: 'plus', kind: kind),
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
    ProductMedicineListState state,
    ProductMedicineListController controller,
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
                    kind: kind,
                    onTap: () => _openForm(
                      context,
                      ref,
                      args: ProductMedicineFormArgs(
                        isFrom: 'click',
                        docCode: row.docCode ?? '',
                        kind: kind,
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

/// One request / sale: product, farmer, date and quantity.
class _RequestCard extends StatelessWidget {
  const _RequestCard({
    required this.row,
    required this.kind,
    required this.onTap,
  });

  final ProductMedicineRow row;
  final SaleRequestKind kind;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isSale = kind == SaleRequestKind.farmerSale;

    return DbtRecordCard(
      icon: isSale ? Icons.shopping_bag_outlined : Icons.medication_outlined,
      color: isSale ? const Color(0xFFF57C00) : const Color(0xFF00A99D),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DbtRecordTitle(row.itemDesc ?? row.itemCode ?? ''),
          const SizedBox(height: 6),
          DbtRecordDetail(
            icon: Icons.person_outline_rounded,
            text: '${row.mpName ?? ''} [${row.mpCode ?? ''}]',
          ),
          const SizedBox(height: 6),
          DbtRecordFooter(
            children: [
              DbtRecordDetail(
                icon: Icons.calendar_today_outlined,
                text: row.docDate ?? '',
                shrink: true,
              ),
              DbtValuePill(
                label: l10n.qty,
                value: '${row.qty ?? '-'} ${row.uom ?? ''}'.trim(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
