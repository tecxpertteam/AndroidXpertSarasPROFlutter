import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/config/env_config.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/services/session_manager.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../core/widgets/offline_banner.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../l10n/dashboard_labels.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../dbt_entry/presentation/providers/approved_dbt_providers.dart';
import '../../../dbt_entry/presentation/providers/dbt_admin_providers.dart';
import '../../../dbt_entry/presentation/providers/dbt_approve_providers.dart';
import '../../../dbt_entry/presentation/providers/dbt_monthly_providers.dart';
import '../../../dbt_entry/presentation/providers/dbt_register_providers.dart';
import '../../domain/entities/dashboard_menu_item.dart';
import '../providers/dashboard_providers.dart';
import '../../../notifications/presentation/widgets/notification_marquee.dart';
import '../widgets/customer_care_sheet.dart';
import '../widgets/dashboard_banner_carousel.dart';
import '../widgets/dashboard_header.dart';
import '../widgets/dashboard_menu_card.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  DateTime? _lastBackPress;

  /// Resolved once; the version footer rebuilds with every tab change.
  late final Future<PackageInfo> _packageInfo = PackageInfo.fromPlatform();

  /// Native SessionManager when APIs report "Session Expired".
  Future<bool> _handleSessionExpiredIfNeeded(String? message) async {
    if (!SessionManager.isSessionExpiredMessage(message)) return false;
    final force = await ref.read(sessionManagerProvider).shouldForceLogout();
    if (!force || !mounted) return force;
    await ref.read(loginControllerProvider.notifier).logout();
    if (!mounted) return true;
    context.showSnackBar(
      AppLocalizations.of(context).sessionExpired,
      isError: true,
    );
    context.goNamed(RouteNames.login);
    return true;
  }

  Future<void> _showCustomerCare() async {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );
    try {
      final contact = await ref
          .read(dashboardRepositoryProvider)
          .getCustomerCare();
      if (!mounted) return;
      Navigator.of(context, rootNavigator: true).pop();
      await showCustomerCareSheet(context, contact: contact);
    } catch (e) {
      if (!mounted) return;
      Navigator.of(context, rootNavigator: true).pop();
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      if (await _handleSessionExpiredIfNeeded(failure.message)) return;
      if (!mounted) return;
      context.showSnackBar(failure.message, isError: true);
    }
  }

  Future<void> _logout() async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.logout),
        content: Text(l10n.logoutConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.logout),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await ref.read(loginControllerProvider.notifier).logout();
    if (mounted) context.goNamed(RouteNames.login);
  }

  void _openModule(DashboardMenuItem item) {
    final prefs = ref.read(prefsServiceProvider);

    // Match EntityFragment.cardDbtentry routing.
    if (item.id == DashboardModuleId.dbtEntry) {
      if (prefs.userAppType == 'A') {
        context.pushNamed(
          RouteNames.dbtEntryAdmin,
          extra: const DbtAdminArgs(fromScreen: '1', toolbarName: 'DBT Entry'),
        );
        return;
      }
      if (prefs.descriptionFlag == '1') {
        context.pushNamed(
          RouteNames.approvedDbtEntry,
          extra: ApprovedDbtArgs(
            isFrom: '1',
            vlcCode: prefs.vlcCodeUploader,
            vlcName: prefs.vendorName,
            mccCode: prefs.mccCode,
          ),
        );
        return;
      }
      context.pushNamed(RouteNames.dbtEntry);
      return;
    }

    // Match EntityFragment.cardApproved + checkDBTApproveType().
    if (item.id == DashboardModuleId.approveDbt) {
      if (prefs.dbtDcsApprove == '1') {
        context.pushNamed(
          RouteNames.dbtApprove,
          extra: DbtApproveArgs(
            vlcCode: prefs.vlcCodeUploader,
            vlcName: prefs.vendorName,
            mccCode: prefs.mccCode,
          ),
        );
        return;
      }
      context.pushNamed(
        RouteNames.approvedDbtEntry,
        extra: ApprovedDbtArgs(
          isFrom: '0',
          vlcCode: prefs.vlcCodeUploader,
          vlcName: prefs.vendorName,
          mccCode: prefs.mccCode,
        ),
      );
      return;
    }

    // Match ReportFragment DBT Vs Reco.
    if (item.id == DashboardModuleId.dbtVsReco) {
      context.pushNamed(RouteNames.dbtVsReco);
      return;
    }

    // Match ReportFragment.cardDbtRegister.
    if (item.id == DashboardModuleId.dbtRegister) {
      if (prefs.userAppType == 'A') {
        context.pushNamed(
          RouteNames.dbtEntryAdmin,
          extra: const DbtAdminArgs(
            fromScreen: '0',
            toolbarName: 'DBT Register',
          ),
        );
        return;
      }
      context.pushNamed(
        RouteNames.dbtRegister,
        extra: DbtRegisterArgs(
          vlcCode: prefs.vlcCodeUploader,
          vlcName: prefs.vendorName,
          mccCode: prefs.mccCode,
        ),
      );
      return;
    }

    // Match MastersFragment.cardFarmerRegisteration.
    if (item.id == DashboardModuleId.farmerRegistration) {
      context.pushNamed(RouteNames.farmerList);
      return;
    }

    // Match ReportFragment.cardFarmerCollection.
    if (item.id == DashboardModuleId.farmerCollection) {
      context.pushNamed(RouteNames.farmerCollectionReport);
      return;
    }

    // Native DbtApproveReportActivity is a stub; layout matches monthly register.
    if (item.id == DashboardModuleId.dbtApproveReport) {
      context.pushNamed(
        RouteNames.dbtApproveReport,
        extra: DbtMonthlyArgs(
          vlcCode: prefs.vlcCodeUploader,
          vlcName: prefs.vendorName,
          mccCode: prefs.mccCode,
        ),
      );
      return;
    }

    // Match MastersFragment.card_dcs_collection (type A).
    if (item.id == DashboardModuleId.updateDcsMasters) {
      context.pushNamed(RouteNames.dcsList);
      return;
    }

    if (item.id == DashboardModuleId.verifyJanAadhaar) {
      context.pushNamed(RouteNames.verifyJanAadhaar);
      return;
    }

    if (item.id == DashboardModuleId.invalidateJanAadhaar) {
      context.pushNamed(RouteNames.invalidateJanAadhaar);
      return;
    }

    if (item.id == DashboardModuleId.verifyAadhaar) {
      context.pushNamed(RouteNames.verifyAadhaar);
      return;
    }

    // Match EntityFragment.cardDcs / cardBmc (type M).
    if (item.id == DashboardModuleId.dcsCollection) {
      context.pushNamed(RouteNames.dcsCollectionEntry);
      return;
    }

    if (item.id == DashboardModuleId.bmcEntry) {
      context.pushNamed(RouteNames.bmcCollectionEntry);
      return;
    }

    // Match EntityFragment.cardCollection (IoT type "1" → ConnectionScreen).
    if (item.id == DashboardModuleId.farmerShiftCollection) {
      final prefs = ref.read(prefsServiceProvider);
      final collectionType = prefs.getString(
        StorageKeys.prefDcsMilkCollectionType,
      );
      if (collectionType == '1') {
        final adapterOk = prefs.getBool(StorageKeys.prefAdapterAddressKey);
        if (!adapterOk) {
          context.showSnackBar(
            AppLocalizations.of(context).addressNotConfigured,
          );
          context.pushNamed(RouteNames.bleConnection);
          return;
        }
        context.pushNamed(RouteNames.iotMilkCollection);
        return;
      }
      context.pushNamed(RouteNames.farmerShiftCollection);
      return;
    }

    // Match EntityFragment.card_productmedicine.
    if (item.id == DashboardModuleId.productMedicine) {
      context.pushNamed(RouteNames.productMedicineList);
      return;
    }

    // Match EntityFragment.cardFarmerSale.
    if (item.id == DashboardModuleId.farmerSale) {
      context.pushNamed(RouteNames.farmerSaleList);
      return;
    }

    // Match EntityFragment.card_servicerequest.
    if (item.id == DashboardModuleId.serviceRequest) {
      context.pushNamed(RouteNames.serviceRequestList);
      return;
    }

    // Match EntityFragment.cardCattleDetails (type F).
    if (item.id == DashboardModuleId.cattleDetails) {
      context.pushNamed(RouteNames.cattleDetails);
      return;
    }

    // Match ReportFragment.cardCattleRegister (type F).
    if (item.id == DashboardModuleId.cattleRegister) {
      context.pushNamed(RouteNames.cattleRegister);
      return;
    }

    // Match EntityFragment.cardDCSDemand.
    if (item.id == DashboardModuleId.dcsDemand) {
      context.pushNamed(RouteNames.dcsDemandForm);
      return;
    }

    // Match ReportFragment.cardDCSDemandReport.
    if (item.id == DashboardModuleId.dcsDemandReport) {
      context.pushNamed(RouteNames.dcsDemandList);
      return;
    }

    /*
    // Match ReportFragment.cardDCSApprovedDemand.
    if (item.id == DashboardModuleId.dcsApprovedDemand) {
      context.pushNamed(RouteNames.dcsApprovedDemand);
      return;
    }
    */

    // Match ReportFragment.cardbmc_collection (type M).
    if (item.id == DashboardModuleId.bmcTruckSheet) {
      context.pushNamed(RouteNames.bmcTruckSheet);
      return;
    }

    // Match ReportFragment.carddcsbmcreport (type M).
    if (item.id == DashboardModuleId.dcsBmcRegister) {
      context.pushNamed(RouteNames.dcsBmcRegister);
      return;
    }

    // Match ReportFragment.cardLedger (vendor + PREF_SHOW_FARMER).
    if (item.id == DashboardModuleId.ledgerReport) {
      context.pushNamed(RouteNames.ledgerReport);
      return;
    }

    // Match ReportFragment.cardsocietycollection.
    if (item.id == DashboardModuleId.societyCollection) {
      context.pushNamed(RouteNames.societyCollection);
      return;
    }

    // Match ReportFragment.cardFarmerSale (report register).
    if (item.id == DashboardModuleId.farmerSaleRegister) {
      context.pushNamed(RouteNames.farmerSaleRegister);
      return;
    }

    // Match ReportFragment.card_productstatus.
    if (item.id == DashboardModuleId.productStatus) {
      context.pushNamed(RouteNames.productStatus);
      return;
    }

    // Match ReportFragment.cardMilkPurhcaseRegister (type F).
    if (item.id == DashboardModuleId.farmerMilkPurchaseRegister) {
      context.pushNamed(RouteNames.farmerMilkPurchaseRegister);
      return;
    }

    // Match ReportFragment.card_cycle_wise_payment (type F).
    if (item.id == DashboardModuleId.farmerCycleWisePayment) {
      context.pushNamed(RouteNames.farmerCycleWisePayment);
      return;
    }

    // Match ReportFragment.cardFarmerProfile (type F).
    if (item.id == DashboardModuleId.farmerProfile) {
      context.pushNamed(RouteNames.farmerProfile);
      return;
    }

    // Match ReportFragment.card_transport_report (type B).
    if (item.id == DashboardModuleId.transportReport) {
      context.pushNamed(RouteNames.transportReport);
      return;
    }

    // Match ReportFragment.card_bill_print.
    if (item.id == DashboardModuleId.milkBillPrint) {
      context.pushNamed(RouteNames.milkBillPrint);
      return;
    }

    // Match ReportFragment.cardDCSBillPrint.
    if (item.id == DashboardModuleId.dcsSaleBillPrint) {
      context.pushNamed(RouteNames.dcsSaleBillPrint);
      return;
    }

    // Match ReportFragment.cardTransporterBill.
    if (item.id == DashboardModuleId.transporterBillPrint) {
      context.pushNamed(RouteNames.transporterBillPrint);
      return;
    }

    // Match ReportFragment.cardTankerTesting (type B).
    if (item.id == DashboardModuleId.tankerTesting) {
      context.pushNamed(RouteNames.tankerTesting);
      return;
    }

    // Native EntityFragment.cardLiveTracking (layout GONE; type B Report menu).
    if (item.id == DashboardModuleId.liveTracking) {
      context.pushNamed(RouteNames.trackTanker);
      return;
    }

    context.pushNamed(
      RouteNames.module,
      pathParameters: {'moduleId': item.routeId},
    );
  }

  void _selectTab(DashboardTab tab) {
    ref.read(dashboardSelectedTabProvider.notifier).state = tab;
  }

  /// Native ViewPager behaviour: swipe the cards to move between tabs.
  void _onMenuSwipe(
    DragEndDetails details,
    List<DashboardTab> tabs,
    DashboardTab current,
  ) {
    final velocity = details.primaryVelocity ?? 0;
    if (velocity.abs() < 250) return;
    final index = tabs.indexOf(current);
    final next = index + (velocity < 0 ? 1 : -1);
    if (index < 0 || next < 0 || next >= tabs.length) return;
    _selectTab(tabs[next]);
  }

  void _onBackPressed() {
    final now = DateTime.now();
    if (_lastBackPress == null ||
        now.difference(_lastBackPress!) > const Duration(seconds: 2)) {
      _lastBackPress = now;
      context.showSnackBar(AppLocalizations.of(context).pressBackAgain);
      return;
    }
    SystemNavigator.pop();
  }

  Widget _buildOverflowMenu(AppLocalizations l10n) {
    final errorColor = Theme.of(context).colorScheme.error;
    return PopupMenuButton<_DashMenuAction>(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      onSelected: (action) async {
        switch (action) {
          case _DashMenuAction.language:
            context.pushNamed(RouteNames.changeLanguage);
          case _DashMenuAction.terminalSettings:
            context.pushNamed(RouteNames.terminalSettings);
          case _DashMenuAction.customerCare:
            await _showCustomerCare();
          case _DashMenuAction.logout:
            await _logout();
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: _DashMenuAction.language,
          child: _MenuActionRow(
            icon: Icons.translate_rounded,
            label: l10n.changeLanguage,
          ),
        ),
        PopupMenuItem(
          value: _DashMenuAction.terminalSettings,
          child: _MenuActionRow(
            icon: Icons.settings_outlined,
            label: l10n.terminalSettings,
          ),
        ),
        PopupMenuItem(
          value: _DashMenuAction.customerCare,
          child: _MenuActionRow(
            icon: Icons.headset_mic_outlined,
            label: l10n.customerCare,
          ),
        ),
        const PopupMenuDivider(),
        PopupMenuItem(
          value: _DashMenuAction.logout,
          child: _MenuActionRow(
            icon: Icons.logout_rounded,
            label: l10n.logout,
            color: errorColor,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(dashboardSettingsProvider);
    final tabs = ref.watch(dashboardVisibleTabsProvider);
    final selectedTab = ref.watch(dashboardSelectedTabProvider);
    final items = ref.watch(dashboardMenuItemsProvider);
    final header = ref.watch(dashboardHeaderProvider);
    final online = ref.watch(isOnlineProvider).valueOrNull ?? true;
    final l10n = AppLocalizations.of(context);
    final userInitial = () {
      final name = ref.watch(prefsServiceProvider).currentUserName.trim();
      return name.isNotEmpty ? name[0].toUpperCase() : 'U';
    }();

    // Keep selected tab valid when role-based tabs change.
    if (tabs.isNotEmpty && !tabs.contains(selectedTab)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(dashboardSelectedTabProvider.notifier).state = tabs.first;
      });
    }
    // Same fallback as dashboardMenuItemsProvider while the tab is corrected.
    final currentTab = tabs.contains(selectedTab) || tabs.isEmpty
        ? selectedTab
        : tabs.first;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        _onBackPressed();
      },
      // White status-bar icons over the blue header. Only status-bar fields
      // are set so the navigation bar keeps whatever it already had.
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark,
        ),
        child: Scaffold(
          body: Column(
            children: [
              DashboardHeader(
                title: l10n.dashboard,
                subtitle: header ?? EnvConfig.appName,
                userInitial: userInitial,
                profileTooltip: l10n.dcsProfile,
                notificationsTooltip: l10n.notifications,
                onProfileTap: () => context.pushNamed(RouteNames.dcsProfile),
                onNotificationsTap: () =>
                    context.pushNamed(RouteNames.notificationList),
                menu: _buildOverflowMenu(l10n),
                tabs: tabs,
                selectedTab: currentTab,
                tabLabel: (tab) => dashboardTabLabel(l10n, tab),
                onTabSelected: _selectTab,
                // Status-bar inset is already applied by the header.
                notice: MediaQuery.removePadding(
                  context: context,
                  removeTop: true,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (!online)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: const OfflineBanner(),
                          ),
                        ),
                      const NotificationMarquee(),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: MediaQuery.removePadding(
                  context: context,
                  removeTop: true,
                  child: settings.when(
                    loading: () => _WaveBackdrop(
                      child: LoadingIndicator(message: l10n.loadingDashboard),
                    ),
                    error: (e, _) => _WaveBackdrop(
                      child: _DashboardError(
                        message: '${l10n.failedDashboard}\n$e',
                        retryLabel: l10n.retry,
                        onRetry: () =>
                            ref.invalidate(dashboardSettingsProvider),
                      ),
                    ),
                    data: (_) => CustomScrollView(
                      // Clamped so the wave never detaches from the header.
                      physics: const ClampingScrollPhysics(),
                      slivers: [
                        const SliverToBoxAdapter(child: _BannerSection()),
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onHorizontalDragEnd: (details) =>
                                _onMenuSwipe(details, tabs, currentTab),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                _SectionTitle(
                                  label: dashboardTabLabel(l10n, currentTab),
                                  count: items.length,
                                ),
                                AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 260),
                                  switchInCurve: Curves.easeOutCubic,
                                  switchOutCurve: Curves.easeIn,
                                  layoutBuilder: (current, previous) => Stack(
                                    alignment: Alignment.topCenter,
                                    children: [...previous, ?current],
                                  ),
                                  transitionBuilder: (child, animation) =>
                                      FadeTransition(
                                        opacity: animation,
                                        child: SlideTransition(
                                          position: Tween<Offset>(
                                            begin: const Offset(0, 0.04),
                                            end: Offset.zero,
                                          ).animate(animation),
                                          child: child,
                                        ),
                                      ),
                                  child: items.isEmpty
                                      ? _EmptyMenus(
                                          key: ValueKey('empty-$currentTab'),
                                          message: l10n.noMenus,
                                        )
                                      : _MenuGrid(
                                          key: ValueKey(currentTab),
                                          items: items,
                                          onOpen: _openModule,
                                        ),
                                ),
                                const Spacer(),
                                _VersionFooter(future: _packageInfo),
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
      ),
    );
  }
}

enum _DashMenuAction { language, terminalSettings, customerCare, logout }

class _MenuActionRow extends StatelessWidget {
  const _MenuActionRow({required this.icon, required this.label, this.color});

  final IconData icon;
  final String label;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final effective = color ?? Theme.of(context).colorScheme.onSurface;
    return Row(
      children: [
        Icon(icon, size: 20, color: effective),
        const SizedBox(width: 12),
        Flexible(
          child: Text(label, style: TextStyle(color: effective)),
        ),
      ],
    );
  }
}

/// Blue wave that continues the header (native `home_header` artwork).
class _HeaderWave extends StatelessWidget {
  const _HeaderWave();

  static const height = 96.0;

  @override
  Widget build(BuildContext context) {
    return const ClipPath(
      clipper: DashboardWaveClipper(),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: DecoratedBox(
          decoration: BoxDecoration(gradient: dashboardHeaderGradient),
        ),
      ),
    );
  }
}

/// Wave on top with centred content, for the loading and error states.
class _WaveBackdrop extends StatelessWidget {
  const _WaveBackdrop({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned(top: 0, left: 0, right: 0, child: _HeaderWave()),
        Positioned.fill(child: child),
      ],
    );
  }
}

/// Banner carousel overlapping the header wave, as in the native dashboard.
class _BannerSection extends StatelessWidget {
  const _BannerSection();

  @override
  Widget build(BuildContext context) {
    return const Stack(
      children: [
        Positioned(top: 0, left: 0, right: 0, child: _HeaderWave()),
        Padding(
          padding: EdgeInsets.only(top: 6),
          child: DashboardBannerCarousel(),
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.label, required this.count});

  final String label;
  final int count;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final color = isDark
        ? theme.colorScheme.onSurface
        : AppColors.brandDarkBlue;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
      child: Row(
        children: [
          Container(
            height: 18,
            width: 4,
            decoration: BoxDecoration(
              color: AppColors.brandBlue,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleMedium?.copyWith(
                color: color,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          if (count > 0) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.brandBlue.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '$count',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: isDark
                      ? theme.colorScheme.onSurface
                      : AppColors.brandBlue,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Card grid built from rows (not a GridView) so it can report an intrinsic
/// height to the surrounding [SliverFillRemaining].
class _MenuGrid extends StatelessWidget {
  const _MenuGrid({super.key, required this.items, required this.onOpen});

  final List<DashboardMenuItem> items;
  final ValueChanged<DashboardMenuItem> onOpen;

  static const _spacing = 12.0;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final columns = width >= 900
        ? 4
        : width >= 600
        ? 3
        : 2;
    // Icon tile + paddings are fixed; only the label grows with text scale.
    final cardHeight = 104 + MediaQuery.textScalerOf(context).scale(48);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var start = 0; start < items.length; start += columns)
            Padding(
              padding: const EdgeInsets.only(bottom: _spacing),
              child: SizedBox(
                height: cardHeight,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var c = 0; c < columns; c++) ...[
                      if (c > 0) const SizedBox(width: _spacing),
                      Expanded(
                        child: start + c < items.length
                            ? DashboardMenuCard(
                                item: items[start + c],
                                onTap: () => onOpen(items[start + c]),
                              )
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _EmptyMenus extends StatelessWidget {
  const _EmptyMenus({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.dashboard_customize_outlined,
            size: 48,
            color: theme.colorScheme.outline,
          ),
          const SizedBox(height: 12),
          Text(
            message,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _DashboardError extends StatelessWidget {
  const _DashboardError({
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  final String message;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, _HeaderWave.height, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.cloud_off_rounded,
              size: 48,
              color: theme.colorScheme.error,
            ),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(retryLabel),
              style: FilledButton.styleFrom(minimumSize: const Size(160, 48)),
            ),
          ],
        ),
      ),
    );
  }
}

class _VersionFooter extends StatelessWidget {
  const _VersionFooter({required this.future});

  final Future<PackageInfo> future;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return FutureBuilder<PackageInfo>(
      future: future,
      builder: (context, snapshot) {
        final info = snapshot.data;
        final label = info == null
            ? ''
            : 'v${info.version} (${info.buildNumber})';
        return Padding(
          padding: EdgeInsets.only(
            top: 4,
            bottom: 12 + MediaQuery.paddingOf(context).bottom,
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        );
      },
    );
  }
}
