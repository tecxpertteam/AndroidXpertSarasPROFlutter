import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/date_utils.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_record_widgets.dart';
import '../../data/models/transporter_bill_print_models.dart';
import '../providers/transporter_bill_print_providers.dart';

class TransporterBillPrintScreen extends ConsumerWidget {
  const TransporterBillPrintScreen({super.key});

  Future<void> _pickFromDate(
    BuildContext context,
    TransporterBillPrintController controller,
    String? current,
  ) async {
    final initial = AppDateUtils.tryParseApi(current) ?? DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(initial.year - 5),
      lastDate: DateTime(initial.year + 1),
    );
    if (picked != null) await controller.setFromDate(picked);
  }

  Future<void> _pickToDate(
    BuildContext context,
    TransporterBillPrintController controller,
    String? current,
  ) async {
    final initial = AppDateUtils.tryParseApi(current) ?? DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(initial.year - 5),
      lastDate: DateTime(initial.year + 1),
    );
    if (picked != null) await controller.setToDate(picked);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(transporterBillPrintControllerProvider);
    final controller =
        ref.read(transporterBillPrintControllerProvider.notifier);
    final busy = state.isLoading || state.isDownloading;

    ref.listen<TransporterBillPrintState>(
      transporterBillPrintControllerProvider,
      (prev, next) {
        if (next.message != null && next.message != prev?.message) {
          context.showSnackBar(next.message!, isError: next.isError);
        }
      },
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
            DbtScreenHeader(title: l10n.menuTransporterBillPrint),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: LoadingOverlay(
                  isLoading: busy,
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
                                child: Column(
                                  children: [
                                    _buildFilterTypeSelector(
                                      state,
                                      controller,
                                    ),
                                    const SizedBox(height: 8),
                                    DbtCard(
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: DbtFieldTile(
                                              icon:
                                                  Icons.calendar_month_outlined,
                                              label: l10n.fromDate,
                                              value: state.fromDate,
                                              placeholder: l10n.select,
                                              onTap: () => _pickFromDate(
                                                context,
                                                controller,
                                                state.fromDate,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: DbtFieldTile(
                                              icon: Icons
                                                  .event_available_outlined,
                                              label: l10n.toDate,
                                              value: state.toDate,
                                              placeholder: l10n.select,
                                              onTap: () => _pickToDate(
                                                context,
                                                controller,
                                                state.toDate,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (state.hasLoaded && state.bills.isEmpty && !busy)
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: DbtEmptyState(message: l10n.noRecordFound),
                        )
                      else if (state.bills.isNotEmpty) ...[
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                            child: DbtCentered(
                              child: DbtSectionTitle(
                                title: l10n.records,
                                count: '${state.bills.length}',
                              ),
                            ),
                          ),
                        ),
                        SliverPadding(
                          padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                          sliver: SliverList.separated(
                            itemCount: state.bills.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 10),
                            itemBuilder: (context, index) {
                              final bill = state.bills[index];
                              return DbtCentered(
                                child: _BillCard(
                                  bill: bill,
                                  l10n: l10n,
                                  onTap: state.isDownloading
                                      ? null
                                      : () => controller.downloadAndShare(bill),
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
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterTypeSelector(
    TransporterBillPrintState state,
    TransporterBillPrintController controller,
  ) {
    final isDocDate = state.dateFilterType == 'DocumentDate';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              onTap: () => controller.setDateFilterType('DocumentDate'),
              borderRadius: BorderRadius.circular(8),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: isDocDate
                      ? const Color(0xFF1565C0)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    'Document Date',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: isDocDate ? Colors.white : const Color(0xFF64748B),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: InkWell(
              onTap: () => controller.setDateFilterType('BillPeriod'),
              borderRadius: BorderRadius.circular(8),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: !isDocDate
                      ? const Color(0xFF1565C0)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    'Bill Period',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: !isDocDate ? Colors.white : const Color(0xFF64748B),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BillCard extends StatelessWidget {
  const _BillCard({
    required this.bill,
    required this.l10n,
    required this.onTap,
  });

  final TransporterBillItem bill;
  final AppLocalizations l10n;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return DbtRecordCard(
      icon: Icons.picture_as_pdf_outlined,
      color: const Color(0xFFC62828),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DbtRecordTitle(bill.docCode ?? '—'),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              DbtValuePill(label: l10n.fromLabel, value: bill.fromDate ?? '—'),
              DbtValuePill(label: l10n.toLabel, value: bill.toDate ?? '—'),
            ],
          ),
        ],
      ),
    );
  }
}
