import '../features/dashboard/domain/entities/dashboard_menu_item.dart';
import 'app_localizations.dart';

String dashboardTabLabel(AppLocalizations l10n, DashboardTab tab) {
  return switch (tab) {
    DashboardTab.entry => l10n.tabEntry,
    DashboardTab.report => l10n.tabReport,
    DashboardTab.masters => l10n.tabMasters,
  };
}

String dashboardModuleLabel(AppLocalizations l10n, DashboardModuleId id) {
  return switch (id) {
    DashboardModuleId.dbtEntry => l10n.menuDbtEntry,
    DashboardModuleId.approveDbt => l10n.menuApproveDbt,
    DashboardModuleId.farmerShiftCollection => l10n.menuFarmerShiftCollection,
    DashboardModuleId.productMedicine => l10n.menuProductMedicine,
    DashboardModuleId.farmerSale => l10n.menuFarmerSale,
    DashboardModuleId.serviceRequest => l10n.menuServiceRequest,
    DashboardModuleId.cattleDetails => l10n.menuCattleDetails,
    DashboardModuleId.bmcEntry => l10n.menuBmcEntry,
    DashboardModuleId.dcsCollection => l10n.menuDcsCollection,
    DashboardModuleId.liveTracking => l10n.menuLiveTracking,
    DashboardModuleId.dcsDemand => l10n.menuDcsDemand,
    DashboardModuleId.dbtApprove => l10n.menuDbtApprove,
    DashboardModuleId.dbtRegister => l10n.menuDbtRegister,
    DashboardModuleId.farmerCollection => l10n.menuFarmerCollection,
    DashboardModuleId.dbtVsReco => l10n.menuDbtVsReco,
    DashboardModuleId.bmcTruckSheet => l10n.menuBmcTruckSheet,
    DashboardModuleId.dcsBmcRegister => l10n.menuDcsBmcRegister,
    DashboardModuleId.ledgerReport => l10n.menuLedgerReport,
    DashboardModuleId.societyCollection => l10n.menuSocietyCollection,
    DashboardModuleId.farmerSaleRegister => l10n.menuFarmerSaleRegister,
    DashboardModuleId.productStatus => l10n.menuProductStatus,
    DashboardModuleId.dcsDemandReport => '${l10n.menuDcsDemand} Report',
    DashboardModuleId.dcsApprovedDemand => l10n.menuDcsApprovedDemand,
    DashboardModuleId.farmerMilkPurchaseRegister =>
      l10n.menuFarmerMilkPurchaseRegister,
    DashboardModuleId.farmerCycleWisePayment =>
      l10n.menuFarmerCycleWisePayment,
    DashboardModuleId.cattleRegister => l10n.menuCattleRegister,
    DashboardModuleId.farmerProfile => l10n.menuFarmerProfile,
    DashboardModuleId.dbtApproveReport => l10n.menuDbtApproveReport,
    DashboardModuleId.transportReport => l10n.menuTransportReport,
    DashboardModuleId.milkBillPrint => l10n.menuMilkBillPrint,
    DashboardModuleId.dcsSaleBillPrint => l10n.menuDcsSaleBillPrint,
    DashboardModuleId.transporterBillPrint => l10n.menuTransporterBillPrint,
    DashboardModuleId.tankerTesting => l10n.menuTankerTesting,
    DashboardModuleId.farmerRegistration => l10n.menuFarmerRegistration,
    DashboardModuleId.updateDcsMasters => l10n.menuUpdateDcsMasters,
    DashboardModuleId.verifyJanAadhaar => l10n.menuVerifyJanAadhaar,
    DashboardModuleId.invalidateJanAadhaar => l10n.menuInvalidateJanAadhaar,
    DashboardModuleId.verifyAadhaar => l10n.menuVerifyAadhaar,
  };
}
