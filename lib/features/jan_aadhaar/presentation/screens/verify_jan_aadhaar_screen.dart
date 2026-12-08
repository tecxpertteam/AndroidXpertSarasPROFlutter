import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_farmer_picker_sheet.dart';
import '../../../dbt_entry/presentation/widgets/dbt_record_widgets.dart';
import '../providers/jan_aadhaar_providers.dart';

class VerifyJanAadhaarScreen extends ConsumerWidget {
  const VerifyJanAadhaarScreen({super.key});

  Future<void> _pickFarmer(
    BuildContext context,
    VerifyJanState state,
    VerifyJanController controller,
  ) async {
    final l10n = AppLocalizations.of(context);
    final farmers = state.farmers.where((f) => (f.mpCode ?? '').isNotEmpty);
    final picked = await showDbtOptionPicker<String>(
      context: context,
      title: l10n.farmer,
      searchHint: l10n.search,
      emptyText: l10n.noRecordFound,
      selected: state.selectedMpCode,
      icon: Icons.person_outline,
      options: [
        for (final farmer in farmers)
          DbtPickerOption(
            value: farmer.mpCode!,
            title:
                '${farmer.mpName ?? ''} '
                '[${farmer.mpCodeVlcUploader ?? farmer.mpCode}]',
            searchTerms: [
              farmer.mpName ?? '',
              farmer.mpCodeVlcUploader ?? '',
              farmer.mpCode ?? '',
            ],
          ),
      ],
    );
    if (picked != null) controller.selectFarmer(picked);
  }

  Future<void> _showMembers(
    BuildContext context,
    WidgetRef ref,
    VerifyJanState state,
  ) async {
    final controller = ref.read(verifyJanControllerProvider.notifier);
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        final sheetL10n = AppLocalizations.of(ctx);
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: DbtSectionTitle(title: sheetL10n.selectMember),
                ),
              ),
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  itemCount: state.members.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (_, index) {
                    final member = state.members[index];
                    return DbtRecordCard(
                      icon: Icons.person_outline,
                      color: const Color(0xFF1E88E5),
                      onTap: () {
                        Navigator.pop(ctx);
                        controller.selectMember(member);
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          DbtRecordTitle(member.nameEn ?? ''),
                          const SizedBox(height: 4),
                          DbtRecordDetail(
                            icon: Icons.badge_outlined,
                            text:
                                '${member.memberType ?? ''} · ${member.memberId ?? ''}',
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
    controller.dismissMemberSheet();
  }

  Future<void> _showOtp(BuildContext context, WidgetRef ref) async {
    final controller = ref.read(verifyJanControllerProvider.notifier);
    final otpController = TextEditingController();
    final submitted = await showModalBottomSheet<bool>(
      context: context,
      isDismissible: false,
      enableDrag: false,
      builder: (ctx) {
        final sheetL10n = AppLocalizations.of(ctx);
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 16,
            bottom: MediaQuery.viewInsetsOf(ctx).bottom + 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                sheetL10n.enterOtp,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: otpController,
                keyboardType: TextInputType.number,
                maxLength: 6,
                decoration: InputDecoration(
                  labelText: sheetL10n.otp,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              DbtPrimaryButton(
                label: sheetL10n.submitOtp,
                icon: Icons.sms_outlined,
                onPressed: () => Navigator.pop(ctx, true),
              ),
            ],
          ),
        );
      },
    );
    if (submitted == true) {
      await controller.submitOtp(otpController.text);
    } else {
      controller.dismissOtpSheet();
    }
    otpController.dispose();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(verifyJanControllerProvider);
    final controller = ref.read(verifyJanControllerProvider.notifier);
    final prefs = ref.watch(prefsServiceProvider);
    final selected = state.farmers
        .where((f) => f.mpCode == state.selectedMpCode)
        .firstOrNull;
    final farmerTitle = selected == null
        ? ''
        : '${selected.mpName ?? ''} '
              '[${selected.mpCodeVlcUploader ?? selected.mpCode}]';

    ref.listen<VerifyJanState>(verifyJanControllerProvider, (prev, next) {
      if (next.message != null && next.message != prev?.message) {
        context.showSnackBar(next.message!, isError: next.isError);
      }
      if (next.showMemberSheet &&
          next.showMemberSheet != prev?.showMemberSheet) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted) _showMembers(context, ref, next);
        });
      }
      if (next.showOtpSheet && next.showOtpSheet != prev?.showOtpSheet) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted) _showOtp(context, ref);
        });
      }
      if (next.verified && next.verified != prev?.verified) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted) Navigator.of(context).pop(true);
        });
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
              title: l10n.menuVerifyJanAadhaar,
              subtitle: '${prefs.vendorName} [${prefs.vlcCodeUploader}]',
            ),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: LoadingOverlay(
                  isLoading: state.isBusy,
                  child: ListView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                    children: [
                      Stack(
                        children: [
                          const Positioned(
                            top: 0,
                            left: 0,
                            right: 0,
                            child: DbtHeaderWave(),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: DbtCentered(
                              child: DbtSectionCard(
                                icon: Icons.verified_user_outlined,
                                color: const Color(0xFF1E88E5),
                                title: l10n.farmer,
                                child: Column(
                                  children: [
                                    DbtSelectorTile(
                                      selected: farmerTitle.trim().isNotEmpty,
                                      title: farmerTitle.trim(),
                                      placeholder: l10n.select,
                                      onTap: () => _pickFarmer(
                                        context,
                                        state,
                                        controller,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    DbtFieldTile(
                                      icon: Icons.person_outline,
                                      label: l10n.fatherName,
                                      value: state.fatherName.isEmpty
                                          ? null
                                          : state.fatherName,
                                      placeholder: '—',
                                    ),
                                    const SizedBox(height: 10),
                                    DbtFieldTile(
                                      icon: Icons.badge_outlined,
                                      label: l10n.janAadhaar,
                                      value: state.janAadhar.isEmpty
                                          ? null
                                          : state.janAadhar,
                                      placeholder: '—',
                                    ),
                                    const SizedBox(height: 10),
                                    DbtFieldTile(
                                      icon: Icons.phone_outlined,
                                      label: l10n.mobileNumber,
                                      value: state.mobile.isEmpty
                                          ? null
                                          : state.mobile,
                                      placeholder: '—',
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: DbtActionBar(
          child: DbtPrimaryButton(
            label: l10n.submit,
            icon: Icons.check_rounded,
            onPressed: state.isBusy ? null : controller.submitForMembers,
          ),
        ),
      ),
    );
  }
}
