import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_farmer_picker_sheet.dart';
import '../providers/service_request_providers.dart';

class ServiceRequestFormScreen extends ConsumerStatefulWidget {
  const ServiceRequestFormScreen({super.key, required this.args});

  final ServiceRequestFormArgs args;

  @override
  ConsumerState<ServiceRequestFormScreen> createState() =>
      _ServiceRequestFormScreenState();
}

class _ServiceRequestFormScreenState
    extends ConsumerState<ServiceRequestFormScreen> {
  final _type = TextEditingController();
  final _remarks = TextEditingController();

  @override
  void dispose() {
    _type.dispose();
    _remarks.dispose();
    super.dispose();
  }

  Future<void> _confirmDelete(ServiceRequestFormController controller) async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.delete),
        content: Text(l10n.deleteServiceRequestConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (ok == true) await controller.delete();
  }

  Future<void> _pickFarmer(
    ServiceRequestFormState state,
    ServiceRequestFormController controller,
  ) async {
    FocusScope.of(context).unfocus();
    final l10n = AppLocalizations.of(context);
    final picked = await showDbtOptionPicker<String>(
      context: context,
      title: l10n.selectFarmer,
      searchHint: l10n.searchFarmer,
      emptyText: l10n.noFarmersFound,
      selected: state.mpUploaderCode,
      options: [
        for (final farmer in state.farmers)
          dbtFarmerOption(
            value: farmer.mpCodeVlcUploader ?? '',
            name: farmer.mpName,
            code: farmer.mpCodeVlcUploader,
          ),
      ],
    );
    if (picked != null) controller.selectFarmer(picked);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final args = widget.args;
    final state = ref.watch(serviceRequestFormControllerProvider(args));
    final controller = ref.read(
      serviceRequestFormControllerProvider(args).notifier,
    );
    final prefs = ref.watch(prefsServiceProvider);

    if (_type.text != state.type) _type.text = state.type;
    if (_remarks.text != state.remarks) _remarks.text = state.remarks;

    ref.listen<ServiceRequestFormState>(
      serviceRequestFormControllerProvider(args),
      (prev, next) {
        if (next.message != null && next.message != prev?.message) {
          context.showSnackBar(next.message!, isError: next.isError);
        }
        if ((next.saved && next.saved != prev?.saved) ||
            (next.deleted && next.deleted != prev?.deleted)) {
          context.pop();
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
              title: args.isEdit
                  ? l10n.editServiceRequest
                  : l10n.addServiceRequest,
              subtitle: '${prefs.vendorName} [${prefs.vlcCodeUploader}]',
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
                        child: _buildForm(l10n, state, controller),
                      ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: state.isLoading
            ? null
            : DbtActionBar(
                child: Row(
                  children: [
                    if (args.isEdit) ...[
                      Expanded(
                        flex: 2,
                        child: DbtDeleteButton(
                          label: l10n.delete,
                          onPressed: state.isBusy
                              ? null
                              : () => _confirmDelete(controller),
                        ),
                      ),
                      const SizedBox(width: 12),
                    ],
                    Expanded(
                      flex: 3,
                      child: DbtPrimaryButton(
                        label: l10n.submit,
                        icon: Icons.check_rounded,
                        onPressed: state.isBusy ? null : controller.save,
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildForm(
    AppLocalizations l10n,
    ServiceRequestFormState state,
    ServiceRequestFormController controller,
  ) {
    final farmer = state.farmers
        .where((f) => f.mpCodeVlcUploader == state.mpUploaderCode)
        .firstOrNull;
    final farmerName = (farmer?.mpName ?? state.mpName).trim();

    return ListView(
      padding: const EdgeInsets.only(bottom: 20),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      children: [
        Stack(
          children: [
            const Positioned(top: 0, left: 0, right: 0, child: DbtHeaderWave()),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: DbtCentered(
                child: DbtSectionCard(
                  icon: Icons.person_outline_rounded,
                  color: const Color(0xFF7E57C2),
                  title: l10n.farmer,
                  child: DbtSelectorTile(
                    selected: state.mpUploaderCode.isNotEmpty,
                    title: farmerName,
                    subtitle: state.mpUploaderCode,
                    placeholder: l10n.selectFarmer,
                    // The farmer is fixed once a request exists.
                    onTap: widget.args.isEdit
                        ? null
                        : () => _pickFarmer(state, controller),
                  ),
                ),
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
          child: DbtCentered(
            child: DbtSectionCard(
              icon: Icons.support_agent_outlined,
              color: const Color(0xFF1E88E5),
              title: l10n.requestDetails,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DbtTextInput(
                    controller: _type,
                    label: l10n.serviceType,
                    enabled: !state.fieldsLocked,
                    // Wraps so a long type stays readable; no line breaks.
                    keyboardType: TextInputType.text,
                    minLines: 1,
                    maxLines: 3,
                    textInputAction: TextInputAction.next,
                    onChanged: controller.setType,
                  ),
                  const SizedBox(height: 14),
                  DbtTextInput(
                    controller: _remarks,
                    label: l10n.remarks,
                    enabled: !state.fieldsLocked,
                    minLines: 2,
                    maxLines: 4,
                    onChanged: controller.setRemarks,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
