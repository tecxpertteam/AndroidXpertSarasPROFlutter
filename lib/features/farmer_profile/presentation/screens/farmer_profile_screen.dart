import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_record_widgets.dart';
import '../providers/farmer_profile_providers.dart';

class FarmerProfileScreen extends ConsumerWidget {
  const FarmerProfileScreen({super.key});

  String _v(String? value) {
    if (value == null || value.trim().isEmpty) return 'N/A';
    return value.trim();
  }

  String _prefer(String? name, String? code) {
    if (name != null && name.trim().isNotEmpty) return name.trim();
    return _v(code);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(farmerProfileControllerProvider);
    final profile = state.profile;

    ref.listen<FarmerProfileState>(farmerProfileControllerProvider, (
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
              title: l10n.menuFarmerProfile,
              subtitle: profile == null ? null : _v(profile.mpUploaderCode),
              actions: [
                DbtHeaderAction(
                  icon: Icons.refresh,
                  tooltip: l10n.refresh,
                  onPressed: state.isLoading
                      ? null
                      : () => ref
                            .read(farmerProfileControllerProvider.notifier)
                            .load(),
                ),
              ],
            ),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: LoadingOverlay(
                  isLoading: state.isLoading,
                  child: profile == null
                      ? state.isLoading
                            ? const SizedBox.expand()
                            : DbtEmptyState(message: l10n.noProfileData)
                      : ListView(
                          padding: EdgeInsets.fromLTRB(
                            16,
                            4,
                            16,
                            20 + MediaQuery.paddingOf(context).bottom,
                          ),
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
                                    child: DbtRecordCard(
                                      icon: Icons.person_outline,
                                      color: const Color(0xFF0067BD),
                                      onTap: null,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          DbtRecordTitle(_v(profile.vlcName)),
                                          const SizedBox(height: 4),
                                          DbtRecordDetail(
                                            icon: Icons.badge_outlined,
                                            text: _v(profile.mpUploaderCode),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            DbtCentered(
                              child: DbtSectionCard(
                                icon: Icons.person_outline,
                                color: const Color(0xFF1E88E5),
                                title: l10n.personal,
                                child: Column(
                                  children: [
                                    _ProfileField(
                                      icon: Icons.wc_outlined,
                                      label: l10n.gender,
                                      value: _v(profile.gender),
                                    ),
                                    _ProfileField(
                                      icon: Icons.phone_outlined,
                                      label: l10n.phone,
                                      value: _v(profile.mobile),
                                    ),
                                    _ProfileField(
                                      icon: Icons.home_outlined,
                                      label: l10n.address1,
                                      value: _v(profile.address1),
                                    ),
                                    _ProfileField(
                                      icon: Icons.home_work_outlined,
                                      label: l10n.address2,
                                      value: _v(profile.address2),
                                    ),
                                    _ProfileField(
                                      icon: Icons.fingerprint,
                                      label: l10n.aadhaar,
                                      value: _v(profile.jaAadhar),
                                    ),
                                    _ProfileField(
                                      icon: Icons.badge_outlined,
                                      label: l10n.janAadhaar,
                                      value: _v(profile.janAadharNo),
                                    ),
                                    _ProfileField(
                                      icon: Icons.category_outlined,
                                      label: l10n.casteCategory,
                                      value: _v(profile.castCode),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 14),
                            DbtCentered(
                              child: DbtSectionCard(
                                icon: Icons.place_outlined,
                                color: const Color(0xFF00897B),
                                title: l10n.location,
                                child: Column(
                                  children: [
                                    _ProfileField(
                                      icon: Icons.map_outlined,
                                      label: l10n.district,
                                      value: _prefer(
                                        profile.districtName,
                                        profile.districtCode,
                                      ),
                                    ),
                                    _ProfileField(
                                      icon: Icons.grid_view_outlined,
                                      label: l10n.block,
                                      value: _prefer(
                                        profile.blockName,
                                        profile.blockCode,
                                      ),
                                    ),
                                    _ProfileField(
                                      icon: Icons.layers_outlined,
                                      label: l10n.zone,
                                      value: _prefer(
                                        profile.zoneName,
                                        profile.zoneCode,
                                      ),
                                    ),
                                    _ProfileField(
                                      icon: Icons.holiday_village_outlined,
                                      label: l10n.revenueVillage,
                                      value: _v(profile.revenueVillageCode),
                                    ),
                                    _ProfileField(
                                      icon: Icons.account_balance_outlined,
                                      label: l10n.gramPanchayat,
                                      value: _prefer(
                                        profile.gramPanchayatName,
                                        profile.gramPanchayatCode,
                                      ),
                                    ),
                                    _ProfileField(
                                      icon: Icons.groups_outlined,
                                      label: l10n.panchayatSamiti,
                                      value: _v(profile.panchayatSamitiCode),
                                    ),
                                    _ProfileField(
                                      icon: Icons.how_to_vote_outlined,
                                      label: l10n.vidhanSabha,
                                      value: _v(profile.vidhanSabhaCode),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 14),
                            DbtCentered(
                              child: DbtSectionCard(
                                icon: Icons.account_balance_outlined,
                                color: const Color(0xFF6D4C41),
                                title: l10n.bank,
                                child: Column(
                                  children: [
                                    _ProfileField(
                                      icon: Icons.account_balance_outlined,
                                      label: l10n.bankName,
                                      value: _v(profile.bankName),
                                    ),
                                    _ProfileField(
                                      icon: Icons.numbers_outlined,
                                      label: l10n.accountNoShort,
                                      value: _v(profile.accountNo),
                                    ),
                                    _ProfileField(
                                      icon: Icons.person_outline,
                                      label: l10n.payeeName,
                                      value: _v(profile.payeeName),
                                    ),
                                    _ProfileField(
                                      icon: Icons.qr_code_2_outlined,
                                      label: l10n.ifsc,
                                      value: _v(profile.ifscCode),
                                    ),
                                  ],
                                ),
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

class _ProfileField extends StatelessWidget {
  const _ProfileField({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final missing = value == 'N/A';
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: DbtFieldTile(
        icon: icon,
        label: label,
        value: value,
        placeholder: 'N/A',
        valueColor: missing ? Theme.of(context).colorScheme.error : null,
      ),
    );
  }
}
