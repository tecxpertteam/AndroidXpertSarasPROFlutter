import 'package:flutter/material.dart';

import 'entities/dashboard_menu_item.dart';

/// All dashboard cards defined in native Entity / Report / Masters fragments.
class DashboardMenuCatalog {
  DashboardMenuCatalog._();

  static const entry = <DashboardMenuItem>[
    DashboardMenuItem(
      id: DashboardModuleId.dbtEntry,
      title: 'DBT Entry',
      icon: Icons.edit_note_rounded,
      tab: DashboardTab.entry,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.approveDbt,
      title: 'Approve DBT Entry',
      icon: Icons.verified_outlined,
      tab: DashboardTab.entry,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.farmerShiftCollection,
      title: 'Farmer Shift Wise Collection',
      icon: Icons.water_drop_outlined,
      tab: DashboardTab.entry,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.productMedicine,
      title: 'Product/Medicine Request',
      icon: Icons.medical_services_outlined,
      tab: DashboardTab.entry,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.farmerSale,
      title: 'Farmer Sale',
      icon: Icons.shopping_bag_outlined,
      tab: DashboardTab.entry,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.serviceRequest,
      title: 'Service Request',
      icon: Icons.support_agent_outlined,
      tab: DashboardTab.entry,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.cattleDetails,
      title: 'Cattle Details',
      icon: Icons.pets_outlined,
      tab: DashboardTab.entry,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.bmcEntry,
      title: 'BMC Collection',
      icon: Icons.local_shipping_outlined,
      tab: DashboardTab.entry,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.dcsCollection,
      title: 'DCS Collection',
      icon: Icons.warehouse_outlined,
      tab: DashboardTab.entry,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.dcsDemand,
      title: 'DCS Demand',
      icon: Icons.request_quote_outlined,
      tab: DashboardTab.entry,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.dbtApprove,
      title: 'DBT Approve',
      icon: Icons.fact_check_outlined,
      tab: DashboardTab.entry,
    ),
  ];

  static const report = <DashboardMenuItem>[
    DashboardMenuItem(
      id: DashboardModuleId.dbtRegister,
      title: 'DBT Register',
      icon: Icons.list_alt_outlined,
      tab: DashboardTab.report,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.farmerCollection,
      title: 'Farmer Collection',
      icon: Icons.analytics_outlined,
      tab: DashboardTab.report,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.dbtVsReco,
      title: 'DBT Vs Reco',
      icon: Icons.compare_arrows_outlined,
      tab: DashboardTab.report,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.bmcTruckSheet,
      title: 'BMC Truck Sheet',
      icon: Icons.receipt_long_outlined,
      tab: DashboardTab.report,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.dcsBmcRegister,
      title: 'DCS BMC Register',
      icon: Icons.app_registration_outlined,
      tab: DashboardTab.report,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.ledgerReport,
      title: 'Ledger Report',
      icon: Icons.menu_book_outlined,
      tab: DashboardTab.report,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.societyCollection,
      title: 'Society Collection',
      icon: Icons.groups_outlined,
      tab: DashboardTab.report,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.farmerSaleRegister,
      title: 'Farmer Sale Register',
      icon: Icons.storefront_outlined,
      tab: DashboardTab.report,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.productStatus,
      title: 'Product Status',
      icon: Icons.inventory_2_outlined,
      tab: DashboardTab.report,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.dcsDemandReport,
      title: 'DCS Demand Report',
      icon: Icons.description_outlined,
      tab: DashboardTab.report,
    ),
    /*
    DashboardMenuItem(
      id: DashboardModuleId.dcsApprovedDemand,
      title: 'DCS Approved Demand',
      icon: Icons.assignment_turned_in_outlined,
      tab: DashboardTab.report,
    ),
    */
    DashboardMenuItem(
      id: DashboardModuleId.farmerMilkPurchaseRegister,
      title: 'Farmer Milk Purchase Register',
      icon: Icons.shopping_cart_outlined,
      tab: DashboardTab.report,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.farmerCycleWisePayment,
      title: 'Farmer Cycle Wise Payment',
      icon: Icons.payments_outlined,
      tab: DashboardTab.report,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.cattleRegister,
      title: 'Cattle Register',
      icon: Icons.cruelty_free_outlined,
      tab: DashboardTab.report,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.farmerProfile,
      title: 'Farmer Profile View',
      icon: Icons.badge_outlined,
      tab: DashboardTab.report,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.dbtApproveReport,
      title: 'DBT Approve Report',
      icon: Icons.summarize_outlined,
      tab: DashboardTab.report,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.transportReport,
      title: 'BMC Report',
      icon: Icons.fire_truck_outlined,
      tab: DashboardTab.report,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.milkBillPrint,
      title: 'Milk Bill Print',
      icon: Icons.print_outlined,
      tab: DashboardTab.report,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.dcsSaleBillPrint,
      title: 'DCS Sale Bill Print',
      icon: Icons.local_printshop_outlined,
      tab: DashboardTab.report,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.transporterBillPrint,
      title: 'Transporter Bill Print',
      icon: Icons.print_outlined,
      tab: DashboardTab.report,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.tankerTesting,
      title: 'Tanker Testing',
      icon: Icons.science_outlined,
      tab: DashboardTab.report,
    ),

    /// Native Entity card is GONE; shown on Report for type B (transporter).
    DashboardMenuItem(
      id: DashboardModuleId.liveTracking,
      title: 'Track Tanker',
      icon: Icons.my_location_outlined,
      tab: DashboardTab.report,
    ),
  ];

  static const masters = <DashboardMenuItem>[
    DashboardMenuItem(
      id: DashboardModuleId.farmerRegistration,
      title: 'Farmer Registration',
      icon: Icons.person_add_alt_1_outlined,
      tab: DashboardTab.masters,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.updateDcsMasters,
      title: 'Update DCS Masters',
      icon: Icons.settings_applications_outlined,
      tab: DashboardTab.masters,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.verifyJanAadhaar,
      title: 'Validate Janaadhaar',
      icon: Icons.verified_user_outlined,
      tab: DashboardTab.masters,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.invalidateJanAadhaar,
      title: 'Invalidate Janaadhar',
      icon: Icons.gpp_bad_outlined,
      tab: DashboardTab.masters,
    ),
    DashboardMenuItem(
      id: DashboardModuleId.verifyAadhaar,
      title: 'Verify Aadhaar',
      icon: Icons.fingerprint,
      tab: DashboardTab.masters,
    ),
  ];
}
