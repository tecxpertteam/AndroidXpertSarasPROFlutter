import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_localizations.dart';

import '../../features/auth/presentation/screens/forgot_password_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/reset_password_screen.dart';
import '../../features/common/presentation/screens/feature_placeholder_screen.dart';
import '../../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../../features/dbt_entry/presentation/providers/approved_dbt_providers.dart';
import '../../features/dbt_entry/presentation/providers/dbt_admin_providers.dart';
import '../../features/dbt_entry/presentation/providers/dbt_approve_providers.dart';
import '../../features/dbt_entry/presentation/providers/dbt_entry_providers.dart';
import '../../features/dbt_entry/presentation/providers/dbt_monthly_providers.dart';
import '../../features/dbt_entry/presentation/providers/dbt_register_providers.dart';
import '../../features/dbt_entry/presentation/screens/approved_dbt_entry_screen.dart';
import '../../features/dbt_entry/presentation/screens/dbt_approve_screen.dart';
import '../../features/dbt_entry/presentation/screens/dbt_entry_admin_screen.dart';
import '../../features/dbt_entry/presentation/screens/dbt_entry_screen.dart';
import '../../features/dbt_entry/presentation/screens/dbt_farmer_monthly_screen.dart';
import '../../features/dbt_entry/presentation/screens/dbt_register_screen.dart';
import '../../features/dbt_entry/presentation/screens/dbt_vs_reco_screen.dart';
import '../../features/collection_entry/presentation/screens/bmc_collection_entry_screen.dart';
import '../../features/collection_entry/presentation/screens/bmc_dcs_collection_entry_screen.dart';
import '../../features/collection_entry/presentation/screens/dcs_collection_entry_screen.dart';
import '../../features/collection_entry/presentation/screens/dcs_other_list_screen.dart';
import '../../features/farmer_shift_collection/presentation/screens/farmer_shift_collection_screen.dart';
import '../../features/product_medicine/domain/sale_request_kind.dart';
import '../../features/product_medicine/presentation/providers/product_medicine_providers.dart';
import '../../features/product_medicine/presentation/screens/product_medicine_form_screen.dart';
import '../../features/product_medicine/presentation/screens/product_medicine_list_screen.dart';
import '../../features/service_request/presentation/providers/service_request_providers.dart';
import '../../features/service_request/presentation/screens/service_request_form_screen.dart';
import '../../features/service_request/presentation/screens/service_request_list_screen.dart';
import '../../features/cattle/presentation/screens/cattle_detail_screen.dart';
import '../../features/cattle/presentation/screens/cattle_register_screen.dart';
import '../../features/dcs_demand/presentation/providers/dcs_demand_providers.dart';
// import '../../features/dcs_demand/presentation/screens/dcs_approved_demand_screen.dart';
import '../../features/dcs_demand/presentation/screens/dcs_demand_form_screen.dart';
import '../../features/dcs_demand/presentation/screens/dcs_demand_list_screen.dart';
import '../../features/bmc_truck_sheet/presentation/screens/bmc_truck_sheet_screen.dart';
import '../../features/dcs_bmc_register/presentation/screens/dcs_bmc_register_screen.dart';
import '../../features/ledger_report/presentation/screens/ledger_report_screen.dart';
import '../../features/society_collection/presentation/providers/society_collection_providers.dart';
import '../../features/society_collection/presentation/screens/society_collection_screen.dart';
import '../../features/farmer_sale_register/presentation/screens/farmer_sale_register_screen.dart';
import '../../features/product_status/presentation/screens/product_status_screen.dart';
import '../../features/farmer_milk_purchase_register/presentation/screens/farmer_milk_purchase_screen.dart';
import '../../features/farmer_cycle_wise_payment/presentation/screens/farmer_cycle_payment_screen.dart';
import '../../features/farmer_profile/presentation/screens/farmer_profile_screen.dart';
import '../../features/transporter_bmc_report/presentation/screens/transporter_bmc_report_screen.dart';
import '../../features/milk_bill_print/presentation/screens/milk_bill_print_screen.dart';
import '../../features/dcs_sale_bill_print/presentation/screens/dcs_sale_bill_print_screen.dart';
import '../../features/transporter_bill_print/presentation/screens/transporter_bill_print_screen.dart';
import '../../features/tanker_testing_report/presentation/screens/tanker_testing_screen.dart';
import '../../features/track_tanker/presentation/screens/track_tanker_screen.dart';
import '../../features/dcs_profile/presentation/providers/amcu_form_args.dart';
import '../../features/dcs_profile/presentation/screens/amcu_details_screen.dart';
import '../../features/dcs_profile/presentation/screens/dcs_profile_screen.dart';
import '../../features/notifications/presentation/screens/notification_detail_screen.dart';
import '../../features/notifications/presentation/screens/notification_list_screen.dart';
import '../../features/dcs_masters/presentation/providers/dcs_masters_providers.dart';
import '../../features/dcs_masters/presentation/screens/dcs_edit_screen.dart';
import '../../features/dcs_masters/presentation/screens/dcs_list_screen.dart';
import '../../features/farmer_collection_report/presentation/screens/farmer_collection_report_screen.dart';
import '../../features/farmer_registration/presentation/providers/farmer_form_providers.dart';
import '../../features/farmer_registration/presentation/screens/farmer_form_screen.dart';
import '../../features/farmer_registration/presentation/screens/farmer_list_screen.dart';
import '../../features/jan_aadhaar/presentation/screens/invalidate_jan_aadhaar_screen.dart';
import '../../features/jan_aadhaar/presentation/screens/verify_jan_aadhaar_screen.dart';
import '../../features/verify_aadhaar/presentation/screens/verify_aadhaar_screen.dart';
import '../../features/iot_milk_collection/presentation/screens/iot_milk_collection_screen.dart';
import '../../features/rp_vlc_list/presentation/screens/rp_vlc_list_screen.dart';
import '../../features/zone_report/presentation/screens/zone_report_screen.dart';
import '../../features/vlc_zone_list/presentation/screens/vlc_zone_list_screen.dart';
import '../../features/settings/presentation/screens/ble_connection_screen.dart';
import '../../features/settings/presentation/screens/change_language_screen.dart';
import '../../features/settings/presentation/screens/terminal_settings_screen.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';
import '../../features/welcome/presentation/screens/welcome_screen.dart';
import 'route_names.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: RoutePaths.splash,
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: RoutePaths.splash,
        name: RouteNames.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RoutePaths.welcome,
        name: RouteNames.welcome,
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: RoutePaths.login,
        name: RouteNames.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: RoutePaths.home,
        name: RouteNames.home,
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: RoutePaths.rpVlcList,
        name: RouteNames.rpVlcList,
        builder: (context, state) => const RpVlcListScreen(),
      ),
      GoRoute(
        path: RoutePaths.zoneReport,
        name: RouteNames.zoneReport,
        builder: (context, state) => const ZoneReportScreen(),
      ),
      GoRoute(
        path: RoutePaths.vlcZoneList,
        name: RouteNames.vlcZoneList,
        builder: (context, state) => const VlcZoneListScreen(),
      ),
      GoRoute(
        path: RoutePaths.module,
        name: RouteNames.module,
        builder: (context, state) {
          final moduleId = state.pathParameters['moduleId'] ?? '';
          return FeaturePlaceholderScreen(moduleId: moduleId);
        },
      ),
      GoRoute(
        path: RoutePaths.dbtEntry,
        name: RouteNames.dbtEntry,
        builder: (context, state) {
          final extra = state.extra;
          final args = extra is DbtEntryArgs ? extra : null;
          return DbtEntryScreen(args: args);
        },
      ),
      GoRoute(
        path: RoutePaths.dbtEntryAdmin,
        name: RouteNames.dbtEntryAdmin,
        builder: (context, state) {
          final extra = state.extra;
          final args = extra is DbtAdminArgs
              ? extra
              : const DbtAdminArgs(
                  fromScreen: '1',
                  toolbarName: 'DBT Entry',
                );
          return DbtEntryAdminScreen(args: args);
        },
      ),
      GoRoute(
        path: RoutePaths.approvedDbtEntry,
        name: RouteNames.approvedDbtEntry,
        builder: (context, state) {
          final extra = state.extra;
          if (extra is ApprovedDbtArgs) {
            return ApprovedDbtEntryScreen(args: extra);
          }
          return const FeaturePlaceholderScreen(moduleId: 'approvedDbtEntry');
        },
      ),
      GoRoute(
        path: RoutePaths.dbtRegister,
        name: RouteNames.dbtRegister,
        builder: (context, state) {
          final extra = state.extra;
          if (extra is DbtRegisterArgs) {
            return DbtRegisterScreen(args: extra);
          }
          return const FeaturePlaceholderScreen(moduleId: 'dbtRegister');
        },
      ),
      GoRoute(
        path: RoutePaths.dbtFarmerMonthly,
        name: RouteNames.dbtFarmerMonthly,
        builder: (context, state) {
          final extra = state.extra;
          if (extra is DbtMonthlyArgs) {
            return DbtFarmerMonthlyScreen(args: extra);
          }
          return const FeaturePlaceholderScreen(moduleId: 'dbtFarmerMonthly');
        },
      ),
      GoRoute(
        path: RoutePaths.dbtVsReco,
        name: RouteNames.dbtVsReco,
        builder: (context, state) => const DbtVsRecoScreen(),
      ),
      GoRoute(
        path: RoutePaths.dbtApprove,
        name: RouteNames.dbtApprove,
        builder: (context, state) {
          final extra = state.extra;
          if (extra is DbtApproveArgs) {
            return DbtApproveScreen(args: extra);
          }
          return const FeaturePlaceholderScreen(moduleId: 'dbtApprove');
        },
      ),
      GoRoute(
        path: RoutePaths.forgotPassword,
        name: RouteNames.forgotPassword,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: RoutePaths.resetPassword,
        name: RouteNames.resetPassword,
        builder: (context, state) => const ResetPasswordScreen(),
      ),
      GoRoute(
        path: RoutePaths.changeLanguage,
        name: RouteNames.changeLanguage,
        builder: (context, state) => const ChangeLanguageScreen(),
      ),
      GoRoute(
        path: RoutePaths.terminalSettings,
        name: RouteNames.terminalSettings,
        builder: (context, state) => const TerminalSettingsScreen(),
      ),
      GoRoute(
        path: RoutePaths.bleConnection,
        name: RouteNames.bleConnection,
        builder: (context, state) {
          final extra = state.extra;
          final args = extra is BleConnectionArgs
              ? extra
              : const BleConnectionArgs();
          return BleConnectionScreen(args: args);
        },
      ),
      GoRoute(
        path: RoutePaths.iotMilkCollection,
        name: RouteNames.iotMilkCollection,
        builder: (context, state) => const IotMilkCollectionScreen(),
      ),
      GoRoute(
        path: RoutePaths.farmerList,
        name: RouteNames.farmerList,
        builder: (context, state) => const FarmerListScreen(),
      ),
      GoRoute(
        path: RoutePaths.farmerForm,
        name: RouteNames.farmerForm,
        builder: (context, state) {
          final extra = state.extra;
          final args = extra is FarmerFormArgs
              ? extra
              : const FarmerFormArgs(isFrom: 'plus');
          return FarmerFormScreen(args: args);
        },
      ),
      GoRoute(
        path: RoutePaths.farmerCollectionReport,
        name: RouteNames.farmerCollectionReport,
        builder: (context, state) => const FarmerCollectionReportScreen(),
      ),
      GoRoute(
        path: RoutePaths.dbtApproveReport,
        name: RouteNames.dbtApproveReport,
        builder: (context, state) {
          final extra = state.extra;
          if (extra is DbtMonthlyArgs) {
            return DbtFarmerMonthlyScreen(
              args: extra,
              title: AppLocalizations.of(context).menuDbtApproveReport,
            );
          }
          return const FeaturePlaceholderScreen(moduleId: 'dbtApproveReport');
        },
      ),
      GoRoute(
        path: RoutePaths.dcsList,
        name: RouteNames.dcsList,
        builder: (context, state) => const DcsListScreen(),
      ),
      GoRoute(
        path: RoutePaths.dcsEdit,
        name: RouteNames.dcsEdit,
        builder: (context, state) {
          final extra = state.extra;
          if (extra is DcsEditArgs) {
            return DcsEditScreen(args: extra);
          }
          return const FeaturePlaceholderScreen(moduleId: 'dcsEdit');
        },
      ),
      GoRoute(
        path: RoutePaths.verifyJanAadhaar,
        name: RouteNames.verifyJanAadhaar,
        builder: (context, state) => const VerifyJanAadhaarScreen(),
      ),
      GoRoute(
        path: RoutePaths.invalidateJanAadhaar,
        name: RouteNames.invalidateJanAadhaar,
        builder: (context, state) => const InvalidateJanAadhaarScreen(),
      ),
      GoRoute(
        path: RoutePaths.verifyAadhaar,
        name: RouteNames.verifyAadhaar,
        builder: (context, state) => const VerifyAadhaarScreen(),
      ),
      GoRoute(
        path: RoutePaths.dcsCollectionEntry,
        name: RouteNames.dcsCollectionEntry,
        builder: (context, state) => const DcsCollectionEntryScreen(),
      ),
      GoRoute(
        path: RoutePaths.dcsOtherList,
        name: RouteNames.dcsOtherList,
        builder: (context, state) => const DcsOtherListScreen(),
      ),
      GoRoute(
        path: RoutePaths.bmcCollectionEntry,
        name: RouteNames.bmcCollectionEntry,
        builder: (context, state) => const BmcDcsCollectionEntryScreen(),
      ),
      GoRoute(
        path: RoutePaths.bmcCollectionEntryLegacy,
        name: RouteNames.bmcCollectionEntryLegacy,
        builder: (context, state) => const BmcCollectionEntryScreen(),
      ),
      GoRoute(
        path: RoutePaths.farmerShiftCollection,
        name: RouteNames.farmerShiftCollection,
        builder: (context, state) => const FarmerShiftCollectionScreen(),
      ),
      GoRoute(
        path: RoutePaths.productMedicineList,
        name: RouteNames.productMedicineList,
        builder: (context, state) => const ProductMedicineListScreen(
          kind: SaleRequestKind.productMedicine,
        ),
      ),
      GoRoute(
        path: RoutePaths.productMedicineForm,
        name: RouteNames.productMedicineForm,
        builder: (context, state) {
          final extra = state.extra;
          final args = extra is ProductMedicineFormArgs
              ? extra
              : const ProductMedicineFormArgs(
                  isFrom: 'plus',
                  kind: SaleRequestKind.productMedicine,
                );
          return ProductMedicineFormScreen(args: args);
        },
      ),
      GoRoute(
        path: RoutePaths.farmerSaleList,
        name: RouteNames.farmerSaleList,
        builder: (context, state) => const ProductMedicineListScreen(
          kind: SaleRequestKind.farmerSale,
        ),
      ),
      GoRoute(
        path: RoutePaths.farmerSaleForm,
        name: RouteNames.farmerSaleForm,
        builder: (context, state) {
          final extra = state.extra;
          final args = extra is ProductMedicineFormArgs
              ? extra
              : const ProductMedicineFormArgs(
                  isFrom: 'plus',
                  kind: SaleRequestKind.farmerSale,
                );
          return ProductMedicineFormScreen(args: args);
        },
      ),
      GoRoute(
        path: RoutePaths.serviceRequestList,
        name: RouteNames.serviceRequestList,
        builder: (context, state) => const ServiceRequestListScreen(),
      ),
      GoRoute(
        path: RoutePaths.serviceRequestForm,
        name: RouteNames.serviceRequestForm,
        builder: (context, state) {
          final extra = state.extra;
          final args = extra is ServiceRequestFormArgs
              ? extra
              : const ServiceRequestFormArgs(isFrom: 'plus');
          return ServiceRequestFormScreen(args: args);
        },
      ),
      GoRoute(
        path: RoutePaths.cattleDetails,
        name: RouteNames.cattleDetails,
        builder: (context, state) => const CattleDetailScreen(),
      ),
      GoRoute(
        path: RoutePaths.cattleRegister,
        name: RouteNames.cattleRegister,
        builder: (context, state) => const CattleRegisterScreen(),
      ),
      GoRoute(
        path: RoutePaths.dcsDemandList,
        name: RouteNames.dcsDemandList,
        builder: (context, state) => const DcsDemandListScreen(),
      ),
      GoRoute(
        path: RoutePaths.dcsDemandForm,
        name: RouteNames.dcsDemandForm,
        builder: (context, state) {
          final extra = state.extra;
          final args = extra is DcsDemandFormArgs
              ? extra
              : const DcsDemandFormArgs();
          return DcsDemandFormScreen(args: args);
        },
      ),
      /*
      GoRoute(
        path: RoutePaths.dcsApprovedDemand,
        name: RouteNames.dcsApprovedDemand,
        builder: (context, state) => const DcsApprovedDemandScreen(),
      ),
      */
      GoRoute(
        path: RoutePaths.bmcTruckSheet,
        name: RouteNames.bmcTruckSheet,
        builder: (context, state) => const BmcTruckSheetScreen(),
      ),
      GoRoute(
        path: RoutePaths.dcsBmcRegister,
        name: RouteNames.dcsBmcRegister,
        builder: (context, state) => const DcsBmcRegisterScreen(),
      ),
      GoRoute(
        path: RoutePaths.ledgerReport,
        name: RouteNames.ledgerReport,
        builder: (context, state) => const LedgerReportScreen(),
      ),
      GoRoute(
        path: RoutePaths.societyCollection,
        name: RouteNames.societyCollection,
        builder: (context, state) {
          final extra = state.extra;
          final args = extra is SocietyCollectionArgs
              ? extra
              : const SocietyCollectionArgs();
          return SocietyCollectionScreen(args: args);
        },
      ),
      GoRoute(
        path: RoutePaths.farmerSaleRegister,
        name: RouteNames.farmerSaleRegister,
        builder: (context, state) => const FarmerSaleRegisterScreen(),
      ),
      GoRoute(
        path: RoutePaths.productStatus,
        name: RouteNames.productStatus,
        builder: (context, state) => const ProductStatusScreen(),
      ),
      GoRoute(
        path: RoutePaths.farmerMilkPurchaseRegister,
        name: RouteNames.farmerMilkPurchaseRegister,
        builder: (context, state) => const FarmerMilkPurchaseScreen(),
      ),
      GoRoute(
        path: RoutePaths.farmerCycleWisePayment,
        name: RouteNames.farmerCycleWisePayment,
        builder: (context, state) => const FarmerCyclePaymentScreen(),
      ),
      GoRoute(
        path: RoutePaths.farmerProfile,
        name: RouteNames.farmerProfile,
        builder: (context, state) => const FarmerProfileScreen(),
      ),
      GoRoute(
        path: RoutePaths.transportReport,
        name: RouteNames.transportReport,
        builder: (context, state) => const TransporterBmcReportScreen(),
      ),
      GoRoute(
        path: RoutePaths.milkBillPrint,
        name: RouteNames.milkBillPrint,
        builder: (context, state) => const MilkBillPrintScreen(),
      ),
      GoRoute(
        path: RoutePaths.dcsSaleBillPrint,
        name: RouteNames.dcsSaleBillPrint,
        builder: (context, state) => const DcsSaleBillPrintScreen(),
      ),
      GoRoute(
        path: RoutePaths.transporterBillPrint,
        name: RouteNames.transporterBillPrint,
        builder: (context, state) => const TransporterBillPrintScreen(),
      ),
      GoRoute(
        path: RoutePaths.tankerTesting,
        name: RouteNames.tankerTesting,
        builder: (context, state) => const TankerTestingScreen(),
      ),
      GoRoute(
        path: RoutePaths.trackTanker,
        name: RouteNames.trackTanker,
        builder: (context, state) => const TrackTankerScreen(),
      ),
      GoRoute(
        path: RoutePaths.dcsProfile,
        name: RouteNames.dcsProfile,
        builder: (context, state) {
          final vlc = state.uri.queryParameters['vlc'];
          return DcsProfileScreen(vlcUploaderCode: vlc);
        },
      ),
      GoRoute(
        path: RoutePaths.amcuDetails,
        name: RouteNames.amcuDetails,
        builder: (context, state) {
          final extra = state.extra;
          if (extra is AmcuFormArgs) {
            return AmcuDetailsScreen(args: extra);
          }
          return const FeaturePlaceholderScreen(moduleId: 'amcuDetails');
        },
      ),
      GoRoute(
        path: RoutePaths.notificationList,
        name: RouteNames.notificationList,
        builder: (context, state) => const NotificationListScreen(),
      ),
      GoRoute(
        path: RoutePaths.notificationDetail,
        name: RouteNames.notificationDetail,
        builder: (context, state) {
          final doc = state.uri.queryParameters['documentNo'] ?? '';
          return NotificationDetailScreen(documentNo: doc);
        },
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Page not found: ${state.uri}'),
      ),
    ),
  );
});
