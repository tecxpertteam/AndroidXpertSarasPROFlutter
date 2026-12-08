import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/routes/route_names.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_record_widgets.dart';
import '../../data/models/dcs_profile_models.dart';
import '../providers/amcu_form_args.dart';
import '../providers/dcs_profile_providers.dart';

class DcsProfileScreen extends ConsumerWidget {
  const DcsProfileScreen({super.key, this.vlcUploaderCode});

  /// Optional override (zone VLC list). Null → prefs `PREF_VLC_CODE_UPLOADER`.
  final String? vlcUploaderCode;

  String _v(String? value, AppLocalizations l10n) {
    if (value == null || value.trim().isEmpty) return l10n.na;
    return value.trim();
  }

  String _yesNo(String? value, AppLocalizations l10n) {
    final v = (value ?? '').trim().toLowerCase();
    if (v == '1' || v == 'y' || v == 'yes' || v == 'true') return l10n.yes;
    if (v == '0' || v == 'n' || v == 'no' || v == 'false') return l10n.no;
    return _v(value, l10n);
  }

  Future<void> _openMap(
    BuildContext context,
    AppLocalizations l10n,
    DcsProfileDetail profile,
  ) async {
    final lat = profile.latitude?.trim() ?? '';
    final lng = profile.longitude?.trim() ?? '';
    if (lat.isEmpty || lng.isEmpty) {
      context.showSnackBar(l10n.locationNotAvailable, isError: true);
      return;
    }
    final uri = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$lat,$lng',
    );
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) {
      context.showSnackBar(l10n.unableToOpenMaps, isError: true);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(dcsProfileControllerProvider(vlcUploaderCode));
    final controller = ref.read(
      dcsProfileControllerProvider(vlcUploaderCode).notifier,
    );
    final profile = state.profile;
    final busy = state.isLoading || state.isBusy;

    ref.listen<DcsProfileState>(dcsProfileControllerProvider(vlcUploaderCode), (
      prev,
      next,
    ) {
      if (next.message != null && next.message != prev?.message) {
        context.showSnackBar(next.message!, isError: next.isError);
      }
    });

    final hasLocation =
        profile != null &&
        (profile.latitude ?? '').trim().isNotEmpty &&
        (profile.longitude ?? '').trim().isNotEmpty;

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
              title: l10n.dcsProfile,
              subtitle: profile == null
                  ? null
                  : _v(profile.vlcCodeUploader ?? profile.vlcCode, l10n),
              actions: [
                DbtHeaderAction(
                  icon: Icons.refresh,
                  tooltip: l10n.refresh,
                  onPressed: busy ? null : controller.load,
                ),
              ],
            ),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: LoadingOverlay(
                  isLoading: busy,
                  child: profile == null
                      ? busy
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
                                    child: DbtCard(
                                      child: Column(
                                        children: [
                                          CircleAvatar(
                                            radius: 48,
                                            backgroundColor: Theme.of(context)
                                                .colorScheme
                                                .surfaceContainerHighest,
                                            backgroundImage:
                                                state.photoBytes != null
                                                ? MemoryImage(state.photoBytes!)
                                                : null,
                                            child: state.photoBytes == null
                                                ? const Icon(
                                                    Icons.person,
                                                    size: 48,
                                                  )
                                                : null,
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            _v(profile.vlcName, l10n),
                                            textAlign: TextAlign.center,
                                            style: Theme.of(
                                              context,
                                            ).textTheme.titleMedium,
                                          ),
                                          Text(
                                            _v(
                                              profile.vlcCodeUploader ??
                                                  profile.vlcCode,
                                              l10n,
                                            ),
                                            textAlign: TextAlign.center,
                                            style: Theme.of(
                                              context,
                                            ).textTheme.bodySmall,
                                          ),
                                          TextButton.icon(
                                            onPressed: state.isBusy
                                                ? null
                                                : controller.pickAndUploadPhoto,
                                            icon: const Icon(
                                              Icons.photo_camera_outlined,
                                            ),
                                            label: Text(l10n.updatePhoto),
                                          ),
                                          TextButton.icon(
                                            onPressed: state.isBusy
                                                ? null
                                                : () async {
                                                    final updated =
                                                        await context.pushNamed<
                                                          bool
                                                        >(
                                                          RouteNames
                                                              .amcuDetails,
                                                          extra:
                                                              AmcuFormArgs.fromProfile(
                                                                profile,
                                                              ),
                                                        );
                                                    if (updated == true &&
                                                        context.mounted) {
                                                      await controller.load();
                                                    }
                                                  },
                                            icon: const Icon(
                                              Icons
                                                  .precision_manufacturing_outlined,
                                            ),
                                            label: Text(l10n.amcuDetails),
                                          ),
                                          if (hasLocation)
                                            TextButton.icon(
                                              onPressed: () => _openMap(
                                                context,
                                                l10n,
                                                profile,
                                              ),
                                              icon: const Icon(
                                                Icons.map_outlined,
                                              ),
                                              label: Text(l10n.viewOnMap),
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
                                icon: Icons.storefront_outlined,
                                color: const Color(0xFF1E88E5),
                                title: l10n.details,
                                child: Column(
                                  children: [
                                    _ProfileField(
                                      icon: Icons.wc_outlined,
                                      label: l10n.gender,
                                      value: _v(profile.gender, l10n),
                                    ),
                                    _ProfileField(
                                      icon: Icons.phone_outlined,
                                      label: l10n.phone,
                                      value: _v(profile.phone1, l10n),
                                    ),
                                    _ProfileField(
                                      icon: Icons.warehouse_outlined,
                                      label: l10n.bmcMcc,
                                      value: _v(
                                        profile.mccName ?? profile.mcc,
                                        l10n,
                                      ),
                                    ),
                                    _ProfileField(
                                      icon: Icons.water_drop_outlined,
                                      label: l10n.isBmc,
                                      value: _yesNo(profile.isOwnBmc, l10n),
                                    ),
                                    _ProfileField(
                                      icon: Icons.supervisor_account_outlined,
                                      label: l10n.supervisorRp,
                                      value: _v(
                                        profile.supervisorOrRpName,
                                        l10n,
                                      ),
                                    ),
                                    _ProfileField(
                                      icon: Icons.layers_outlined,
                                      label: l10n.zone,
                                      value: _v(profile.zoneName, l10n),
                                    ),
                                    _ProfileField(
                                      icon: Icons.holiday_village_outlined,
                                      label: l10n.revenueVillage,
                                      value: _v(
                                        profile.revenueVillageName,
                                        l10n,
                                      ),
                                    ),
                                    _ProfileField(
                                      icon: Icons.account_balance_outlined,
                                      label: l10n.gramPanchayat,
                                      value: _v(
                                        profile.gramPanchayatName,
                                        l10n,
                                      ),
                                    ),
                                    _ProfileField(
                                      icon: Icons.how_to_vote_outlined,
                                      label: l10n.vidhanSabha,
                                      value: _v(profile.vidhanSabhaName, l10n),
                                    ),
                                    _ProfileField(
                                      icon: Icons.badge_outlined,
                                      label: l10n.pan,
                                      value: _v(profile.pan, l10n),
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
                                      label: l10n.currentBank,
                                      value: _v(
                                        profile.branchName ?? profile.bankName,
                                        l10n,
                                      ),
                                    ),
                                    _ProfileField(
                                      icon: Icons.numbers_outlined,
                                      label: l10n.currentAccount,
                                      value: _v(profile.accountNo, l10n),
                                    ),
                                    _ProfileField(
                                      icon: Icons.savings_outlined,
                                      label: l10n.savingBank,
                                      value: _v(profile.bankBranch2, l10n),
                                    ),
                                    _ProfileField(
                                      icon: Icons.numbers_outlined,
                                      label: l10n.savingAccount,
                                      value: _v(profile.accNo2, l10n),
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
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: DbtFieldTile(
        icon: icon,
        label: label,
        value: value,
        placeholder: AppLocalizations.of(context).na,
      ),
    );
  }
}
