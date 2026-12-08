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
import '../../data/models/dcs_sale_bill_print_models.dart';
import '../providers/dcs_sale_bill_print_providers.dart';

class DcsSaleBillPrintScreen extends ConsumerWidget {
  const DcsSaleBillPrintScreen({super.key});

  Future<void> _pickFromDate(
    BuildContext context,
    DcsSaleBillPrintController controller,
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

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(dcsSaleBillPrintControllerProvider);
    final controller = ref.read(dcsSaleBillPrintControllerProvider.notifier);
    final busy = state.isLoading || state.isDownloading;

    ref.listen<DcsSaleBillPrintState>(dcsSaleBillPrintControllerProvider, (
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
            DbtScreenHeader(title: l10n.menuDcsSaleBillPrint),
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
                                child: DbtCard(
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: DbtFieldTile(
                                          icon: Icons.calendar_month_outlined,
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
                                          icon: Icons.event_available_outlined,
                                          label: l10n.toDate,
                                          value: state.toDate,
                                          placeholder: '—',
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
                      if (state.hasLoaded && state.bills.isEmpty && !busy)
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: DbtEmptyState(message: l10n.noRecordFound),
                        )
                      else if (state.bills.isNotEmpty) ...[
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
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
}

class _BillCard extends StatelessWidget {
  const _BillCard({
    required this.bill,
    required this.l10n,
    required this.onTap,
  });

  final DcsSaleBillItem bill;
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
          DbtRecordTitle(bill.documentCode ?? '—'),
          const SizedBox(height: 8),
          DbtValuePill(label: l10n.date, value: bill.date ?? '—'),
        ],
      ),
    );
  }
}
