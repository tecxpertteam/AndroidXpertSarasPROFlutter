/// Mirrors native WebUtils endpoint path segments.
class ApiEndpoints {
  ApiEndpoints._();

  static const String login = 'CheckLoginDetails';
  static const String getLocation = 'GetAPPLocation';
  static const String resetPassword = 'ResetPwd';
  static const String getCommonApi = 'GetFixedParameter';
  static const String otpGenerate = 'ForgetPasswordOTPGenerate';
  static const String forgotPassword = 'ForgetPasswordResetPwd';

  // DBT Entry
  static const String paymentLifeCycle = 'MPIncentiveEntryGetPaymentCycle';
  static const String mpGetActiveList = 'MPGetActiveList';
  static const String mpIncentiveBilledQty = 'MPIncentiveEntryGetBilledQty';
  static const String mpIncentiveEntryGetQty = 'MPIncentiveEntryGetQty';
  static const String mpIncentiveSaveData = 'MPIncentiveEntrySaveData';
  static const String mpIncentiveDeleteData = 'MPIncentiveEntryDeleteData';
  static const String mpIncentiveEntrySummary = 'MPIncentiveEntrySummaryTotal';
  static const String mpIncentiveEntryGetSummary = 'MPIncentiveEntryGetSummary';
  static const String dbtMonthFarmerMilkPurchaseRegister =
      'DbtMonthFarmerMilkPurchaseRegister';
  static const String mpIncentiveEntryVsReco = 'MPIncentiveEntryVsReco';
  static const String getServerDateTime = 'GetServerDateTime';

  // DBT Entry Admin
  static const String getVlcList = 'GetVLCList';
  static const String getVlcListAll = 'GetVLCListWithALL';

  // RP user (type R)
  static const String getRpVlcList = 'GetRPVLCList';

  // Zone user (type Z)
  static const String milkCollectionBmcGetZoneReport =
      'MilkcollectionBMCDCSGetZoneReport';
  static const String milkCollectionBmcGetZoneReportRouteWise =
      'MilkcollectionBMCDCSGetZoneReportRouteWise';
  static const String milkCollectionBmcUnpostData =
      'MilkcollectionBMCDCSUnpostData';
  static const String getVlcListOfZone = 'GetVLCListOfZone';

  // Approved DBT Entry (bulk)
  static const String approvedGetDataBulk = 'MPIncentiveEntryGetDataBulk';
  static const String postApprovedData = 'MPIncentiveEntryPostData';
  static const String postBulkData = 'MPIncentiveEntrySaveDataBulk';
  static const String dayWiseDbtApprove = 'DayWiseDBTApproveData';
  static const String dayWiseDbtRecoStatus = 'DayWiseDBTGetDCSRecoStatus';
  static const String dayWiseDbtCustomMessage = 'DayWiseDBTGetCustomMsg';

  /// Multipart upload on image base URL (not MilkProcurement.asmx).
  static const String fileUpload = 'FileUploads/FileUpload';
  /// GET download on image base URL (`?filename=` + `key` header).
  static const String fileDownload = 'FileUploads/FileDownload';
  static const String mpSaveAttachmentsData =
      'MPIncentiveEntrySaveAttachmentData';

  // Farmer Registration / Masters
  static const String mpGetList = 'MPGetList';
  static const String mpMasterGetData = 'MPMasterGetData';
  static const String mpGetCastCategory = 'MPGetCastCategory';
  static const String mpDistrictList = 'MPDistictList';
  static const String mpZoneList = 'MPZoneList';
  static const String mpBlockList = 'MPBlockList';
  static const String mpRevenueVillageList = 'MPRevenueVillageList';
  static const String mpGramPanchayatList = 'MPGramPanchayatList';
  static const String mpPanchayatSamitiList = 'MPPanchayatSamitiList';
  static const String mpVidhanSabhaList = 'MPVidhanSabhaList';
  static const String mpMasterSaveData = 'MPMasterSaveData';
  static const String getIfsc = 'GetIFSC';

  // Farmer Collection Report
  static const String mpGetListWithAll = 'MPGetListWithALL';
  static const String mpGetLedger = 'MPGetLedger';

  // Update DCS Masters
  static const String vspVlcMasterGetData = 'VSPVLCMasterGetData';
  static const String vspVlcMasterSaveData = 'VSPVLCMasterSaveData';
  static const String mccGetList = 'MCCGetList';

  // DCS Profile (dashboard avatar)
  static const String dcsUpdateVendorImage = 'DCSUpdateVendorImage';
  static const String dcsUpdateAmcuImage = 'DCSUpdateAMCUImage';
  static const String getAmcuList = 'GetAMCUList';
  static const String getWeighingBrandsList = 'GetWeighingBrandsList';

  // Jan Aadhaar (MilkProcurement)
  static const String mpMasterSaveVerifyJan =
      'MPMasterSaveDataVerifyJanAadharNo';
  static const String mpMasterUnVerifyJan = 'MPMasterUnVerifyJanAadharNo';

  // Jan Aadhaar V2 proxy (BASE_URL_JANV2)
  static const String janAadharGetMemberList = 'JanAadharGetMemberList';
  static const String janAadharGenerateOtp = 'JanAadharGenerateOTP';
  static const String janAadharValidateOtp = 'JanAadharValidateOTP';

  // DCS / BMC Collection Entry
  static const String getVlcListWithShift = 'GetVLCListWithShift';
  static const String getVlcListOfOthersBmc = 'GetVLCListOfOthersBMC';
  static const String getAllTankerList = 'GetAllTankerList';
  static const String dcsMobileGetData = 'MilkcollectionDCSMobileGetData';
  static const String dcsMobileSaveData = 'MilkcollectionDCSMobileSaveData';
  static const String getFixedParameterBmcDcs = 'GetFixedParameterBMCDCS';
  static const String milkCollectionBmcGetBulkRoute =
      'MilkcollectionBMCDCSGetBulkRoute';
  static const String milkCollectionBmcSaveData = 'MilkcollectionBMCSaveData';
  static const String milkCollectionBmcGetData = 'MilkcollectionBMCGetData';
  static const String milkCollectionBmcDcsGetData =
      'MilkcollectionBMCDCSGetData';
  static const String milkCollectionBmcDcsSaveData =
      'MilkcollectionBMCDCSSaveData';
  static const String milkCollectionBmcDcsPostData =
      'MilkcollectionBMCDCSPostData';
  static const String milkCollectionBmcDcsGetRegisterDcs =
      'MilkcollectionBMCDCSGetRegisterDCS';
  static const String milkCollectionBmcDcsGetRegisterTrip =
      'MilkcollectionBMCDCSGetRegisterTrip';
  static const String milkCollectionBmcDcsGetRetestingReport =
      'MilkcollectionBMCDCSGetRetestingReport';
  static const String milkCollectionBmcDcsOwnBmcReport =
      'MilkcollectionBMCDCSOwnBMCReport';
  static const String getBmcSiloDetail = 'GetBMCSiloDetail';
  static const String getBmcSiloQtyFromGaze = 'GetBMCSiloQtyFromGaze';

  // Ledger Report
  static const String getVendorCustomerLedger = 'GetVendorCustomerLedger';

  // Society Collection
  static const String getLedger = 'GetLedger';

  // Farmer Sale Register (report)
  static const String mpSaleProductStatus = 'MPSaleProductStatus';

  // Product Status (report)
  static const String mccSaleRequestProductStatus =
      'MCCSaleRequestProductStatus';

  // Farmer Milk Purchase Register (type F report; not DBT monthly)
  static const String farmerMilkPurchaseRegister =
      'FarmerMilkPurchaseRegister';
  static const String cyclewiseFarmerMilkPurchaseRegister =
      'CyclewiseFarmerMilkPurchaseRegister';

  // Farmer Profile (type F read-only)
  static const String vspVlcMasterGetFarmerData = 'VSPVLCMasterGetFarmerData';

  // Transporter BMC Report (type B)
  static const String milkCollectionBmcGetUserBulkRoute =
      'MilkcollectionBMCDCSGetUserBulkRoute';
  static const String milkCollectionBmcGetMultipleBmc =
      'MilkcollectionBMCDCSGetMultipleBMC';

  // Farmer Shift Wise Collection
  static const String mpGetQtyFatSnf = 'MPGetQtyFATSNF';
  static const String mpGetShiftSummary = 'MPGetShiftSummary';
  static const String mpGetShiftSummaryTotal = 'MPGetShiftSummaryTotal';
  static const String mpDeleteData = 'MPDeleteData';
  static const String vlcDataUploader = 'VLCDATAUPLOADER';
  static const String mpSaveData = 'MPSaveData';
  static const String getFixedParameterDcsMilkCollection =
      'GetFixedParameterDCSMilkCollection';

  // Product / Medicine Request
  static const String mccSaleRequestGetRegister = 'MCCSaleRequestGetRegister';
  static const String mccSaleRequestGetItemAndMpList =
      'MCCSaleRequestGetItemAndMPList';
  static const String mccSaleRequestSaveData = 'MCCSaleRequestSaveData';
  static const String mccSaleRequestDeleteData = 'MCCSaleRequestDeleteData';
  static const String mccSaleRequestGetData = 'MCCSaleRequestGetData';

  // Farmer Sale (same JSON shapes; MPSale* paths)
  static const String mpSaleGetRegister = 'MPSaleGetRegister';
  static const String mpSaleGetData = 'MPSaleGetData';
  static const String mpSaleSaveData = 'MPSaleSaveData';
  static const String mpSaleDeleteData = 'MPSaleDeleteData';

  // Service Request
  static const String serviceRequestGetRegister = 'ServiceRequestGetRegister';
  static const String serviceRequestGetData = 'ServiceRequestGetData';
  static const String serviceRequestSaveData = 'ServiceRequestSaveData';
  static const String serviceRequestDeleteData = 'ServiceRequestDeleteData';

  // Cattle Details / Register
  static const String farmerCattleGetList = 'FarmerCattleGetList';
  static const String farmerCattleSaveData = 'FarmerCattleSaveData';

  // DCS Demand
  static const String getItemCodeList = 'GetItemCodeList';
  static const String getItemPrice = 'GetItemPrice';
  static const String dcsDemandSaveData = 'DCSDemandSaveData';
  static const String getDcsDemandReport = 'GetDCSDemandReport';
  static const String getDcsDemandApprovedReport =
      'GetDCSDemandApprovedQTYReport';
  static const String getDcsAddDemandData = 'GetDCSAddDemandData';
  static const String dcsAddDemandSaveData = 'DCSAddDemandSaveData';

  // Bill print
  static const String getMilkPurchaseBill = 'GetMilkPurchaseBill';
  static const String getDcsSaleBill = 'GetDCSSaleBill';
  static const String getTransporterBill = 'GetTransporterBill';

  // Tanker testing report
  static const String getTankerDetail = 'GetTankerDetail';

  /// Live tanker GPS — native `WebUtils.GET_TANKER_LOCATION`.
  static const String getTankerLocation = 'GetTankerLocation';

  // Dashboard
  static const String getCustomerCareDetail = 'GetCustomerCareDetail';
  /// Native WebUtils.GET_BANNER_DATA — ledger summary carousel for type V.
  static const String getLedgerDashboard = 'GetLedgerDashboard';

  /// PointOfSales.asmx — register/check active session.
  static const String activeUserSession = 'ActiveUserSession';

  // Notifications (PointOfSales.asmx)
  static const String notificationGetRegister = 'NotificationGetRegister';
  static const String notificationGetData = 'NotificationGetData';
  static const String notificationGetAttachment = 'NotificationGetAttachment';
}

/// Exact server message that triggers purchase-register photo dialog.
class DbtPhotoMessages {
  DbtPhotoMessages._();

  static const String purchaseRegisterRequired =
      'Please first provide the photo of purchase register';
}

/// Mirrors native WebUtils string constants used as API parameters.
class ApiParams {
  ApiParams._();

  static const String stopMultipleLoginInApp = 'Stop Multiple Login In APP';
  static const String forgotType = 'Android APP';
  static const String forgotCode = 'Show Forget Pwd';
  static const String androidAppVersion = 'Android APP Version';
  static const String androidAppPackage = 'com.tecxpert.saras_pro';

  static const String androidMpEntry = 'Android MP Incetive Entry';
  static const String multipleScreen = 'Multiple Entry Screen';
  static const String multipleScreenAdmin = 'Multiple Entry Screen Admin';
  static const String skipPaymentCycle = 'Skip Payment Cycle';
  static const String androidMpMaster = 'Android MP Master';
  static const String disableUploaderNo = 'Disable Uploader No';
  static const String janAadharNoMandatory = 'Jan Aadhar No Mandatory';
  static const String showRateAmountFarmerCollection =
      'Show Rate And Amount On Farmer Collection';
  static const String farmerLevelCollection = 'Farmer Level Collection';
  static const String collectionEntrySettings = 'Android Milk Collection BMC DCS';
  static const String addPostFunctionality = 'Add Post functionality';
  static const String viewDcsMilkPurchaseRegister =
      'View DCS Milk Purchase Register';
  static const String androidDbtDailyFarmer =
      'DBT By Daily Farmer Milk Collection';
  static const String qtyDecimalPlaces = 'Qty Decimal Places';
  static const String androidFarmerCollection = 'Android Farmer Collection';
  static const String uomOption = 'UOM option';
}
