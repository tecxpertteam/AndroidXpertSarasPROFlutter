import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

enum DashboardTab { entry, report, masters }

enum DashboardModuleId {
  // Entry
  dbtEntry,
  approveDbt,
  farmerShiftCollection,
  productMedicine,
  farmerSale,
  serviceRequest,
  cattleDetails,
  bmcEntry,
  dcsCollection,
  liveTracking,
  dcsDemand,
  dbtApprove,

  // Report
  dbtRegister,
  farmerCollection,
  dbtVsReco,
  bmcTruckSheet,
  dcsBmcRegister,
  ledgerReport,
  societyCollection,
  farmerSaleRegister,
  productStatus,
  dcsDemandReport,
  dcsApprovedDemand,
  farmerMilkPurchaseRegister,
  farmerCycleWisePayment,
  cattleRegister,
  farmerProfile,
  dbtApproveReport,
  transportReport,
  milkBillPrint,
  dcsSaleBillPrint,
  transporterBillPrint,
  tankerTesting,

  // Masters
  farmerRegistration,
  updateDcsMasters,
  verifyJanAadhaar,
  invalidateJanAadhaar,
  verifyAadhaar,
}

class DashboardMenuItem extends Equatable {
  const DashboardMenuItem({
    required this.id,
    required this.title,
    required this.icon,
    required this.tab,
  });

  final DashboardModuleId id;
  final String title;
  final IconData icon;
  final DashboardTab tab;

  String get routeId => id.name;

  @override
  List<Object?> get props => [id, title, tab];
}
