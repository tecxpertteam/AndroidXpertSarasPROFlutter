import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/di/core_providers.dart';
import '../../../../core/services/prefs_service.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../providers/dcs_demand_providers.dart';

class DcsDemandFormScreen extends ConsumerStatefulWidget {
  const DcsDemandFormScreen({super.key, required this.args});

  final DcsDemandFormArgs args;

  @override
  ConsumerState<DcsDemandFormScreen> createState() =>
      _DcsDemandFormScreenState();
}

class _DcsDemandFormScreenState extends ConsumerState<DcsDemandFormScreen> {
  final _searchController = TextEditingController();
  bool _isSearchOpen = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _pickDate(
    DcsDemandFormController controller,
    String dateStr,
  ) async {
    FocusScope.of(context).unfocus();
    DateTime initialDate = DateTime.now();
    try {
      final parts = dateStr.split('-');
      if (parts.length == 3) {
        final day = int.tryParse(parts[0]) ?? initialDate.day;
        final monthStr = parts[1];
        final year = int.tryParse(parts[2]) ?? initialDate.year;

        const months = [
          'Jan',
          'Feb',
          'Mar',
          'Apr',
          'May',
          'Jun',
          'Jul',
          'Aug',
          'Sep',
          'Oct',
          'Nov',
          'Dec',
        ];
        final monthIndex = months.indexWhere(
          (m) => m.toLowerCase() == monthStr.toLowerCase(),
        );
        final month = monthIndex >= 0 ? monthIndex + 1 : initialDate.month;
        initialDate = DateTime(year, month, day);
      }
    } catch (_) {}

    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(initialDate.year - 5),
      lastDate: DateTime(initialDate.year + 1),
    );
    if (picked != null) {
      await controller.setDate(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final args = widget.args;
    final state = ref.watch(dcsDemandFormControllerProvider(args));
    final controller = ref.read(
      dcsDemandFormControllerProvider(args).notifier,
    );
    final prefs = ref.watch(prefsServiceProvider);

    ref.listen<DcsDemandFormState>(dcsDemandFormControllerProvider(args), (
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
              title: _isSearchOpen
                  ? ''
                  : (args.isEdit ? l10n.editDcsDemand : l10n.addDcsDemand),
              subtitle: _isSearchOpen
                  ? null
                  : '${prefs.vendorName} [${prefs.vlcCodeUploader}]',
              actions: [
                if (!_isSearchOpen)
                  DbtHeaderAction(
                    icon: Icons.search_rounded,
                    tooltip: l10n.searchItem,
                    onPressed: () {
                      setState(() {
                        _isSearchOpen = true;
                      });
                    },
                  )
                else ...[
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: TextField(
                        controller: _searchController,
                        autofocus: true,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                        decoration: InputDecoration(
                          hintText: '${l10n.searchItem}...',
                          hintStyle: const TextStyle(color: Colors.white70),
                          border: InputBorder.none,
                        ),
                        onChanged: controller.updateSearchQuery,
                      ),
                    ),
                  ),
                  DbtHeaderAction(
                    icon: Icons.close_rounded,
                    tooltip: l10n.cancel,
                    onPressed: () {
                      _searchController.clear();
                      controller.updateSearchQuery('');
                      setState(() {
                        _isSearchOpen = false;
                      });
                    },
                  ),
                ],
              ],
            ),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: state.isLoading
                    ? const DbtLoadingBody()
                    : LoadingOverlay(
                        isLoading: state.isBusy,
                        child: Column(
                          children: [
                            _buildDateSection(l10n, state, controller),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(
                                16,
                                12,
                                16,
                                6,
                              ),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  l10n.selectItem,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1E293B),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: state.displayList.isEmpty
                                  ? Center(
                                      child: Text(
                                        l10n.noItemsFound,
                                        style: TextStyle(
                                          color: Colors.grey.shade600,
                                        ),
                                      ),
                                    )
                                  : ListView.builder(
                                      padding: const EdgeInsets.only(
                                        bottom: 12,
                                      ),
                                      itemCount: state.displayList.length,
                                      itemBuilder: (context, index) {
                                        final item = state.displayList[index];
                                        return _ProductDemandCard(
                                          item: item,
                                          prefs: prefs,
                                          isReadOnly: state.isReadOnly,
                                          onQtyChanged: (newQty) {
                                            controller.updateQuantity(
                                              item.itemData.itemCode ?? '',
                                              newQty,
                                            );
                                          },
                                        );
                                      },
                                    ),
                            ),
                          ],
                        ),
                      ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: state.isLoading
            ? null
            : _buildBottomSummaryBar(l10n, state, controller),
      ),
    );
  }

  Widget _buildDateSection(
    AppLocalizations l10n,
    DcsDemandFormState state,
    DcsDemandFormController controller,
  ) {
    return Stack(
      children: [
        const Positioned(top: 0, left: 0, right: 0, child: DbtHeaderWave()),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
          child: DbtCentered(
            child: DbtCard(
              child: InkWell(
                onTap: state.isReadOnly
                    ? null
                    : () => _pickDate(controller, state.date),
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.calendar_month_outlined,
                        color: Color(0xFF1976D2),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.date,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade600,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            state.date.isEmpty ? '-' : state.date,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1E293B),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomSummaryBar(
    AppLocalizations l10n,
    DcsDemandFormState state,
    DcsDemandFormController controller,
  ) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 8,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          12,
          16,
          12 + MediaQuery.paddingOf(context).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total Items: ${state.totalItems}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E293B),
                  ),
                ),
                Text(
                  'Total Amount: ₹ ${state.totalAmount.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1565C0),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: DbtPrimaryButton(
                label: l10n.submit,
                icon: Icons.check_rounded,
                onPressed: (state.isBusy || state.isReadOnly)
                    ? null
                    : controller.save,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProductDemandCard extends StatefulWidget {
  const _ProductDemandCard({
    required this.item,
    required this.prefs,
    required this.isReadOnly,
    required this.onQtyChanged,
  });

  final ProductDemandItem item;
  final PrefsService prefs;
  final bool isReadOnly;
  final ValueChanged<String> onQtyChanged;

  @override
  State<_ProductDemandCard> createState() => _ProductDemandCardState();
}

class _ProductDemandCardState extends State<_ProductDemandCard> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.item.qty);
  }

  @override
  void didUpdateWidget(covariant _ProductDemandCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.item.qty != _controller.text) {
      _controller.text = widget.item.qty;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String? _buildFullImageUrl(PrefsService prefs, String? rawUrl) {
    if (rawUrl == null || rawUrl.trim().isEmpty) return null;
    final trimmed = rawUrl.trim();
    if (trimmed.toLowerCase().startsWith('http://') ||
        trimmed.toLowerCase().startsWith('https://')) {
      return trimmed;
    }

    var activeUrl = prefs.sessionBaseUrl;
    if (activeUrl.isEmpty) {
      activeUrl = EnvConfig.apiBaseUrl;
    }

    var baseHost = activeUrl
        .replaceAll(RegExp(r'/MilkProcurement\.asmx/?'), '/')
        .replaceAll(RegExp(r'MilkProcurement\.asmx/?'), '/');

    if (baseHost.endsWith(':')) {
      final locationCode = prefs.selectedLocationCode;
      if (locationCode.isNotEmpty) {
        baseHost = '$baseHost$locationCode';
      }
    }

    final cleanBase = baseHost.endsWith('/')
        ? baseHost.substring(0, baseHost.length - 1)
        : baseHost;
    final cleanPath = trimmed.startsWith('/') ? trimmed : '/$trimmed';
    return '$cleanBase$cleanPath';
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.item.itemData;
    final name = data.itemDesc ?? data.itemCode ?? '';
    final code = 'Code: ${data.itemCode ?? ''}';
    final uomBase = data.uom ?? '';
    final rateVal = double.tryParse('${data.rate}') ?? 0.0;
    final status = int.tryParse('${data.status}') ?? 0;

    final canEdit = !widget.isReadOnly && status == 0 && rateVal > 0.0;

    String badgeText = uomBase;
    if (status == 1) {
      badgeText = '$uomBase (Approved)';
    } else if (status == 2) {
      badgeText = '$uomBase (Rejected)';
    }

    final showImagePref = widget.prefs.getString(
      StorageKeys.prefShowImage,
      '1',
    );
    final isImageVisible = showImagePref != '0';

    final fullImageUrl = _buildFullImageUrl(widget.prefs, data.imageUrl);

    final shortDesc = (data.shortDescription ?? '').trim();

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isImageVisible) ...[
                  Container(
                    width: 52,
                    height: 52,
                    margin: const EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: fullImageUrl != null
                        ? Image.network(
                            fullImageUrl,
                            width: 52,
                            height: 52,
                            fit: BoxFit.contain,
                            loadingBuilder: (context, child, progress) {
                              if (progress == null) return child;
                              return const Center(
                                child: SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                ),
                              );
                            },
                            errorBuilder: (context, error, stackTrace) {
                              return Icon(
                                Icons.inventory_2_outlined,
                                size: 28,
                                color: Colors.indigo.shade300,
                              );
                            },
                          )
                        : Icon(
                            Icons.inventory_2_outlined,
                            size: 28,
                            color: Colors.indigo.shade300,
                          ),
                  ),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      if (shortDesc.isNotEmpty && shortDesc != name) ...[
                        const SizedBox(height: 2),
                        Text(
                          shortDesc,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xFF475569),
                          ),
                        ),
                      ],
                      const SizedBox(height: 3),
                      Text(
                        code,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: status == 1
                        ? const Color(0xFFECFDF5)
                        : (status == 2
                            ? const Color(0xFFFFF1F2)
                            : const Color(0xFFEFF6FF)),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: status == 1
                          ? const Color(0xFFA7F3D0)
                          : (status == 2
                              ? const Color(0xFFFECDD3)
                              : const Color(0xFFBFDBFE)),
                    ),
                  ),
                  child: Text(
                    badgeText,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: status == 1
                          ? const Color(0xFF047857)
                          : (status == 2
                              ? const Color(0xFFBE123C)
                              : const Color(0xFF1D4ED8)),
                    ),
                  ),
                ),
              ],
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Divider(height: 1, color: Color(0xFFF1F5F9)),
            ),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'RATE',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                          color: Color(0xFF64748B),
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        rateVal > 0.0
                            ? '₹ ${rateVal.toStringAsFixed(2)}'
                            : 'Rate N/A',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: rateVal > 0.0
                              ? const Color(0xFF1E293B)
                              : Colors.red.shade700,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      const Text(
                        'QTY',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                          color: Color(0xFF64748B),
                        ),
                      ),
                      const SizedBox(height: 3),
                      SizedBox(
                        height: 36,
                        child: TextField(
                          controller: _controller,
                          enabled: canEdit,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'[0-9.]'),
                            ),
                          ],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: canEdit
                                ? const Color(0xFF0F172A)
                                : const Color(0xFF64748B),
                          ),
                          decoration: InputDecoration(
                            hintText: '0',
                            hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 6,
                            ),
                            filled: true,
                            fillColor: canEdit
                                ? const Color(0xFFF0F9FF)
                                : const Color(0xFFF1F5F9),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(
                                color: canEdit
                                    ? const Color(0xFF38BDF8)
                                    : const Color(0xFFE2E8F0),
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(
                                color: canEdit
                                    ? const Color(0xFF38BDF8)
                                    : const Color(0xFFE2E8F0),
                              ),
                            ),
                            disabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: const BorderSide(
                                color: Color(0xFFE2E8F0),
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: const BorderSide(
                                color: Color(0xFF0284C7),
                                width: 1.5,
                              ),
                            ),
                          ),
                          onChanged: widget.onQtyChanged,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Amount',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '₹ ${widget.item.amount.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1565C0),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
