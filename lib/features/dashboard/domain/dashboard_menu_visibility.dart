import '../../../core/services/prefs_service.dart';
import 'dashboard_menu_catalog.dart';
import 'entities/dashboard_menu_item.dart';

/// Mirrors EntityFragment / ReportFragment / MastersFragment visibility rules.
class DashboardMenuVisibility {
  DashboardMenuVisibility(this._prefs);

  final PrefsService _prefs;

  String get _type => _prefs.userAppType;

  bool get _showFarmer => _prefs.showFarmer == '1';

  bool get _viewDcsMilk => _prefs.viewDcsMilk == '1';

  bool get _dbtApproveMode => _prefs.dbtDcsApprove == '1';

  List<DashboardTab> visibleTabs() {
    if (_type == 'B') return const [DashboardTab.report];
    if (_type == 'F') {
      return const [DashboardTab.entry, DashboardTab.report];
    }
    // A, M, V and others
    return const [
      DashboardTab.entry,
      DashboardTab.report,
      DashboardTab.masters,
    ];
  }

  String tabLabel(DashboardTab tab) {
    return switch (tab) {
      DashboardTab.entry => 'Entry',
      DashboardTab.report => 'Report',
      DashboardTab.masters => 'Masters',
    };
  }

  List<DashboardMenuItem> itemsFor(DashboardTab tab) {
    final all = switch (tab) {
      DashboardTab.entry => DashboardMenuCatalog.entry,
      DashboardTab.report => DashboardMenuCatalog.report,
      DashboardTab.masters => DashboardMenuCatalog.masters,
    };
    return all.where(_isVisible).toList();
  }

  bool _isVisible(DashboardMenuItem item) {
    return switch (item.tab) {
      DashboardTab.entry => _isEntryVisible(item.id),
      DashboardTab.report => _isReportVisible(item.id),
      DashboardTab.masters => _isMastersVisible(item.id),
    };
  }

  bool _isEntryVisible(DashboardModuleId id) {
    if (_type == 'A') {
      return id == DashboardModuleId.dbtEntry;
    }
    if (_type == 'M') {
      return id == DashboardModuleId.bmcEntry ||
          id == DashboardModuleId.dcsCollection;
    }
    if (_type == 'F') {
      return id == DashboardModuleId.productMedicine ||
          id == DashboardModuleId.serviceRequest ||
          id == DashboardModuleId.cattleDetails;
    }
    if (_type == 'B') {
      return false;
    }

    // Vendor / default (V and others) — EntityFragment else branch
    return switch (id) {
      DashboardModuleId.approveDbt => true,
      DashboardModuleId.bmcEntry => false,
      DashboardModuleId.dcsCollection => false,
      DashboardModuleId.dbtEntry => !_dbtApproveMode,
      DashboardModuleId.dbtApprove => false,
      DashboardModuleId.cattleDetails => false,
      DashboardModuleId.farmerShiftCollection => _showFarmer,
      DashboardModuleId.dcsDemand => _showFarmer,
      DashboardModuleId.productMedicine => _showFarmer,
      DashboardModuleId.serviceRequest => _showFarmer,
      DashboardModuleId.farmerSale => _showFarmer,
      _ => false,
    };
  }

  bool _isReportVisible(DashboardModuleId id) {
    if (_type == 'A') {
      return id == DashboardModuleId.dbtVsReco ||
          id == DashboardModuleId.dbtRegister;
    }
    if (_type == 'M') {
      return id == DashboardModuleId.dcsBmcRegister ||
          id == DashboardModuleId.bmcTruckSheet;
    }
    if (_type == 'F') {
      return id == DashboardModuleId.dbtRegister ||
          id == DashboardModuleId.cattleRegister ||
          id == DashboardModuleId.farmerProfile ||
          id == DashboardModuleId.farmerMilkPurchaseRegister ||
          id == DashboardModuleId.farmerCycleWisePayment;
    }
    if (_type == 'B') {
      return id == DashboardModuleId.transportReport ||
          id == DashboardModuleId.tankerTesting ||
          id == DashboardModuleId.liveTracking;
    }

    // Vendor / default — ReportFragment.updateCardViews()
    final society = _viewDcsMilk || _showFarmer;
    if (_showFarmer) {
      return switch (id) {
        DashboardModuleId.societyCollection => society,
        DashboardModuleId.farmerCollection => true,
        // Native card always GONE; show when day-wise approve is enabled.
        DashboardModuleId.dbtApproveReport => _dbtApproveMode,
        DashboardModuleId.dbtVsReco => false,
        DashboardModuleId.dcsBmcRegister => false,
        DashboardModuleId.bmcTruckSheet => false,
        DashboardModuleId.dbtRegister => true,
        DashboardModuleId.transportReport => false,
        DashboardModuleId.milkBillPrint => true,
        DashboardModuleId.dcsSaleBillPrint => true,
        DashboardModuleId.transporterBillPrint => true,
        // DashboardModuleId.dcsApprovedDemand => true,
        DashboardModuleId.dcsDemandReport => true,
        DashboardModuleId.tankerTesting => false,
        DashboardModuleId.ledgerReport => true,
        DashboardModuleId.farmerSaleRegister => true,
        DashboardModuleId.productStatus => true,
        DashboardModuleId.farmerMilkPurchaseRegister => false,
        DashboardModuleId.farmerCycleWisePayment => false,
        DashboardModuleId.cattleRegister => false,
        DashboardModuleId.farmerProfile => false,
        _ => false,
      };
    }

    return switch (id) {
      DashboardModuleId.societyCollection => society,
      DashboardModuleId.dbtRegister => true,
      DashboardModuleId.dbtApproveReport => _dbtApproveMode,
      DashboardModuleId.milkBillPrint => true,
      DashboardModuleId.dcsSaleBillPrint => true,
      DashboardModuleId.transporterBillPrint => true,
      _ => false,
    };
  }

  bool _isMastersVisible(DashboardModuleId id) {
    if (_type == 'A') {
      return id == DashboardModuleId.updateDcsMasters;
    }
    if (_type == 'M' || _type == 'B') {
      return false;
    }
    // F falls into else in native MastersFragment → farmer + jan cards.
    // Native `cardAadhaar` was View.GONE; Flutter enables Verify Aadhaar for V/F.
    return id == DashboardModuleId.farmerRegistration ||
        id == DashboardModuleId.verifyJanAadhaar ||
        id == DashboardModuleId.invalidateJanAadhaar ||
        id == DashboardModuleId.verifyAadhaar;
  }

  /// Subtitle under app bar — same as DashBoardActivity.name logic.
  String? headerSubtitle() {
    if (_type == 'A' || _type == 'B') return null;
    if (_type == 'M') {
      final name = _prefs.mccName;
      final code = _prefs.mccCodeVlcUploader;
      if (name.isEmpty) return null;
      return '$name [$code]';
    }
    final name = _prefs.vendorName;
    final code = _prefs.vlcCodeUploader;
    if (name.isEmpty) return null;
    return '$name [$code]';
  }
}
