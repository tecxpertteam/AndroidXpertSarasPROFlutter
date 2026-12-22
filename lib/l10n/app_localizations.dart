import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('hi'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Saras Procurement'**
  String get appName;

  /// No description provided for @signInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue milk procurement'**
  String get signInSubtitle;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @userId.
  ///
  /// In en, this message translates to:
  /// **'User ID'**
  String get userId;

  /// No description provided for @enterUserId.
  ///
  /// In en, this message translates to:
  /// **'Enter user ID'**
  String get enterUserId;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get resetPassword;

  /// No description provided for @loadingUnions.
  ///
  /// In en, this message translates to:
  /// **'Loading unions...'**
  String get loadingUnions;

  /// No description provided for @failedLoadUnions.
  ///
  /// In en, this message translates to:
  /// **'Failed to load unions'**
  String get failedLoadUnions;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @selectUnion.
  ///
  /// In en, this message translates to:
  /// **'Union'**
  String get selectUnion;

  /// No description provided for @pleaseSelectUnion.
  ///
  /// In en, this message translates to:
  /// **'Please select union'**
  String get pleaseSelectUnion;

  /// No description provided for @searchUnion.
  ///
  /// In en, this message translates to:
  /// **'Search union'**
  String get searchUnion;

  /// No description provided for @noUnionFound.
  ///
  /// In en, this message translates to:
  /// **'No union found'**
  String get noUnionFound;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// No description provided for @welcomeTo.
  ///
  /// In en, this message translates to:
  /// **'Welcome To'**
  String get welcomeTo;

  /// No description provided for @sarasDairyApp.
  ///
  /// In en, this message translates to:
  /// **'Saras Procurement App'**
  String get sarasDairyApp;

  /// No description provided for @appDescription.
  ///
  /// In en, this message translates to:
  /// **'SARAS is a well-known brand of milk & milk products not only in the State of Rajasthan but also in adjoining States.'**
  String get appDescription;

  /// No description provided for @letGo.
  ///
  /// In en, this message translates to:
  /// **'Let\'s Go'**
  String get letGo;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @logoutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get logoutConfirm;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @changeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change Language'**
  String get changeLanguage;

  /// No description provided for @customerCare.
  ///
  /// In en, this message translates to:
  /// **'Customer Care'**
  String get customerCare;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @noNotifications.
  ///
  /// In en, this message translates to:
  /// **'No notifications'**
  String get noNotifications;

  /// No description provided for @languageSetEnglish.
  ///
  /// In en, this message translates to:
  /// **'Language set to English'**
  String get languageSetEnglish;

  /// No description provided for @languageSetHindi.
  ///
  /// In en, this message translates to:
  /// **'Language set to Hindi'**
  String get languageSetHindi;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @hindi.
  ///
  /// In en, this message translates to:
  /// **'Hindi'**
  String get hindi;

  /// No description provided for @defaultLabel.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get defaultLabel;

  /// No description provided for @pressBackAgain.
  ///
  /// In en, this message translates to:
  /// **'Please click BACK again to exit'**
  String get pressBackAgain;

  /// No description provided for @noMenus.
  ///
  /// In en, this message translates to:
  /// **'No menus available for this user'**
  String get noMenus;

  /// No description provided for @loadingDashboard.
  ///
  /// In en, this message translates to:
  /// **'Loading dashboard...'**
  String get loadingDashboard;

  /// No description provided for @failedDashboard.
  ///
  /// In en, this message translates to:
  /// **'Failed to load dashboard settings'**
  String get failedDashboard;

  /// No description provided for @dashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboard;

  /// No description provided for @tabEntry.
  ///
  /// In en, this message translates to:
  /// **'Entry'**
  String get tabEntry;

  /// No description provided for @tabReport.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get tabReport;

  /// No description provided for @tabMasters.
  ///
  /// In en, this message translates to:
  /// **'Masters'**
  String get tabMasters;

  /// No description provided for @menuDbtEntry.
  ///
  /// In en, this message translates to:
  /// **'DBT Entry'**
  String get menuDbtEntry;

  /// No description provided for @menuApproveDbt.
  ///
  /// In en, this message translates to:
  /// **'Approve DBT Entry'**
  String get menuApproveDbt;

  /// No description provided for @menuFarmerShiftCollection.
  ///
  /// In en, this message translates to:
  /// **'Farmer Shift Wise Collection'**
  String get menuFarmerShiftCollection;

  /// No description provided for @menuProductMedicine.
  ///
  /// In en, this message translates to:
  /// **'Product/Medicine Request'**
  String get menuProductMedicine;

  /// No description provided for @menuFarmerSale.
  ///
  /// In en, this message translates to:
  /// **'Farmer Sale'**
  String get menuFarmerSale;

  /// No description provided for @menuServiceRequest.
  ///
  /// In en, this message translates to:
  /// **'Service Request'**
  String get menuServiceRequest;

  /// No description provided for @menuCattleDetails.
  ///
  /// In en, this message translates to:
  /// **'Cattle Details'**
  String get menuCattleDetails;

  /// No description provided for @menuBmcEntry.
  ///
  /// In en, this message translates to:
  /// **'BMC Collection'**
  String get menuBmcEntry;

  /// No description provided for @menuDcsCollection.
  ///
  /// In en, this message translates to:
  /// **'DCS Collection'**
  String get menuDcsCollection;

  /// No description provided for @menuLiveTracking.
  ///
  /// In en, this message translates to:
  /// **'Track Tanker'**
  String get menuLiveTracking;

  /// No description provided for @menuDcsDemand.
  ///
  /// In en, this message translates to:
  /// **'DCS Demand'**
  String get menuDcsDemand;

  /// No description provided for @menuDbtApprove.
  ///
  /// In en, this message translates to:
  /// **'DBT Approve'**
  String get menuDbtApprove;

  /// No description provided for @menuDbtRegister.
  ///
  /// In en, this message translates to:
  /// **'DBT Register'**
  String get menuDbtRegister;

  /// No description provided for @menuFarmerCollection.
  ///
  /// In en, this message translates to:
  /// **'Farmer Collection'**
  String get menuFarmerCollection;

  /// No description provided for @menuDbtVsReco.
  ///
  /// In en, this message translates to:
  /// **'DBT Vs Reco'**
  String get menuDbtVsReco;

  /// No description provided for @menuBmcTruckSheet.
  ///
  /// In en, this message translates to:
  /// **'BMC Truck Sheet'**
  String get menuBmcTruckSheet;

  /// No description provided for @menuDcsBmcRegister.
  ///
  /// In en, this message translates to:
  /// **'DCS BMC Register'**
  String get menuDcsBmcRegister;

  /// No description provided for @menuLedgerReport.
  ///
  /// In en, this message translates to:
  /// **'Ledger Report'**
  String get menuLedgerReport;

  /// No description provided for @menuSocietyCollection.
  ///
  /// In en, this message translates to:
  /// **'Society Collection'**
  String get menuSocietyCollection;

  /// No description provided for @menuFarmerSaleRegister.
  ///
  /// In en, this message translates to:
  /// **'Farmer Sale Register'**
  String get menuFarmerSaleRegister;

  /// No description provided for @menuProductStatus.
  ///
  /// In en, this message translates to:
  /// **'Product Status'**
  String get menuProductStatus;

  /// No description provided for @menuDcsApprovedDemand.
  ///
  /// In en, this message translates to:
  /// **'DCS Approved Demand'**
  String get menuDcsApprovedDemand;

  /// No description provided for @menuFarmerMilkPurchaseRegister.
  ///
  /// In en, this message translates to:
  /// **'Farmer Milk Purchase Register'**
  String get menuFarmerMilkPurchaseRegister;

  /// No description provided for @menuFarmerCycleWisePayment.
  ///
  /// In en, this message translates to:
  /// **'Farmer Cycle Wise Payment'**
  String get menuFarmerCycleWisePayment;

  /// No description provided for @menuCattleRegister.
  ///
  /// In en, this message translates to:
  /// **'Cattle Register'**
  String get menuCattleRegister;

  /// No description provided for @menuFarmerProfile.
  ///
  /// In en, this message translates to:
  /// **'Farmer Profile View'**
  String get menuFarmerProfile;

  /// No description provided for @menuDbtApproveReport.
  ///
  /// In en, this message translates to:
  /// **'DBT Approve Report'**
  String get menuDbtApproveReport;

  /// No description provided for @menuTransportReport.
  ///
  /// In en, this message translates to:
  /// **'BMC Report'**
  String get menuTransportReport;

  /// No description provided for @menuMilkBillPrint.
  ///
  /// In en, this message translates to:
  /// **'Milk Bill Print'**
  String get menuMilkBillPrint;

  /// No description provided for @menuDcsSaleBillPrint.
  ///
  /// In en, this message translates to:
  /// **'DCS Sale Bill Print'**
  String get menuDcsSaleBillPrint;

  /// No description provided for @menuTransporterBillPrint.
  ///
  /// In en, this message translates to:
  /// **'Transporter Bill Print'**
  String get menuTransporterBillPrint;

  /// No description provided for @menuTankerTesting.
  ///
  /// In en, this message translates to:
  /// **'Tanker Testing'**
  String get menuTankerTesting;

  /// No description provided for @menuFarmerRegistration.
  ///
  /// In en, this message translates to:
  /// **'Farmer Registration'**
  String get menuFarmerRegistration;

  /// No description provided for @menuUpdateDcsMasters.
  ///
  /// In en, this message translates to:
  /// **'Update DCS Masters'**
  String get menuUpdateDcsMasters;

  /// No description provided for @menuVerifyJanAadhaar.
  ///
  /// In en, this message translates to:
  /// **'Validate Janaadhaar'**
  String get menuVerifyJanAadhaar;

  /// No description provided for @menuInvalidateJanAadhaar.
  ///
  /// In en, this message translates to:
  /// **'Invalidate Janaadhar'**
  String get menuInvalidateJanAadhaar;

  /// No description provided for @menuVerifyAadhaar.
  ///
  /// In en, this message translates to:
  /// **'Verify Aadhaar'**
  String get menuVerifyAadhaar;

  /// No description provided for @dcsProfile.
  ///
  /// In en, this message translates to:
  /// **'DCS Profile'**
  String get dcsProfile;

  /// No description provided for @exportCsv.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get exportCsv;

  /// No description provided for @noRecordFound.
  ///
  /// In en, this message translates to:
  /// **'No record found'**
  String get noRecordFound;

  /// No description provided for @updateRequired.
  ///
  /// In en, this message translates to:
  /// **'Update required'**
  String get updateRequired;

  /// No description provided for @updateRequiredBody.
  ///
  /// In en, this message translates to:
  /// **'A newer version of Saras Procurement is available. Please update from the Play Store to continue.'**
  String get updateRequiredBody;

  /// No description provided for @updateOnPlayStore.
  ///
  /// In en, this message translates to:
  /// **'Update on Play Store'**
  String get updateOnPlayStore;

  /// No description provided for @sessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Session expired. Please login again.'**
  String get sessionExpired;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @fromDate.
  ///
  /// In en, this message translates to:
  /// **'From Date'**
  String get fromDate;

  /// No description provided for @toDate.
  ///
  /// In en, this message translates to:
  /// **'To Date'**
  String get toDate;

  /// No description provided for @fromLabel.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get fromLabel;

  /// No description provided for @toLabel.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get toLabel;

  /// No description provided for @toCycle.
  ///
  /// In en, this message translates to:
  /// **'To (cycle)'**
  String get toCycle;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @select.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get select;

  /// No description provided for @selectPlease.
  ///
  /// In en, this message translates to:
  /// **'Please select'**
  String get selectPlease;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @morning.
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get morning;

  /// No description provided for @evening.
  ///
  /// In en, this message translates to:
  /// **'Evening'**
  String get evening;

  /// No description provided for @shift.
  ///
  /// In en, this message translates to:
  /// **'Shift'**
  String get shift;

  /// No description provided for @qty.
  ///
  /// In en, this message translates to:
  /// **'Qty'**
  String get qty;

  /// No description provided for @fat.
  ///
  /// In en, this message translates to:
  /// **'FAT'**
  String get fat;

  /// No description provided for @snf.
  ///
  /// In en, this message translates to:
  /// **'SNF'**
  String get snf;

  /// No description provided for @rate.
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get rate;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @uom.
  ///
  /// In en, this message translates to:
  /// **'UOM'**
  String get uom;

  /// No description provided for @remarks.
  ///
  /// In en, this message translates to:
  /// **'Remarks'**
  String get remarks;

  /// No description provided for @notification.
  ///
  /// In en, this message translates to:
  /// **'Notification'**
  String get notification;

  /// No description provided for @attachment.
  ///
  /// In en, this message translates to:
  /// **'Attachment'**
  String get attachment;

  /// No description provided for @docNo.
  ///
  /// In en, this message translates to:
  /// **'Doc No'**
  String get docNo;

  /// No description provided for @selectReportType.
  ///
  /// In en, this message translates to:
  /// **'Select report type to load'**
  String get selectReportType;

  /// No description provided for @editDcsDemand.
  ///
  /// In en, this message translates to:
  /// **'Edit DCS Demand'**
  String get editDcsDemand;

  /// No description provided for @addDcsDemand.
  ///
  /// In en, this message translates to:
  /// **'Add DCS Demand'**
  String get addDcsDemand;

  /// No description provided for @editServiceRequest.
  ///
  /// In en, this message translates to:
  /// **'Edit Service Request'**
  String get editServiceRequest;

  /// No description provided for @addServiceRequest.
  ///
  /// In en, this message translates to:
  /// **'Add Service Request'**
  String get addServiceRequest;

  /// No description provided for @submitOtp.
  ///
  /// In en, this message translates to:
  /// **'Submit OTP'**
  String get submitOtp;

  /// No description provided for @selectFarmer.
  ///
  /// In en, this message translates to:
  /// **'Select Farmer'**
  String get selectFarmer;

  /// No description provided for @unableToExport.
  ///
  /// In en, this message translates to:
  /// **'Unable to export'**
  String get unableToExport;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @success.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get success;

  /// No description provided for @approve.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get approve;

  /// No description provided for @farmer.
  ///
  /// In en, this message translates to:
  /// **'Farmer'**
  String get farmer;

  /// No description provided for @route.
  ///
  /// In en, this message translates to:
  /// **'Route'**
  String get route;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @view.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get view;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @declaration.
  ///
  /// In en, this message translates to:
  /// **'Declaration'**
  String get declaration;

  /// No description provided for @iAgree.
  ///
  /// In en, this message translates to:
  /// **'I agree'**
  String get iAgree;

  /// No description provided for @reportType.
  ///
  /// In en, this message translates to:
  /// **'Report Type'**
  String get reportType;

  /// No description provided for @searchVlc.
  ///
  /// In en, this message translates to:
  /// **'Search VLC name / code'**
  String get searchVlc;

  /// No description provided for @searchFarmer.
  ///
  /// In en, this message translates to:
  /// **'Search farmer'**
  String get searchFarmer;

  /// No description provided for @noVlcFound.
  ///
  /// In en, this message translates to:
  /// **'No VLC found'**
  String get noVlcFound;

  /// No description provided for @noCattleFound.
  ///
  /// In en, this message translates to:
  /// **'No cattle records found'**
  String get noCattleFound;

  /// No description provided for @noDcsFound.
  ///
  /// In en, this message translates to:
  /// **'No DCS found'**
  String get noDcsFound;

  /// No description provided for @dcsListTitle.
  ///
  /// In en, this message translates to:
  /// **'DCS List'**
  String get dcsListTitle;

  /// No description provided for @addDcs.
  ///
  /// In en, this message translates to:
  /// **'Add DCS'**
  String get addDcs;

  /// No description provided for @dcsAlreadyAddedBothShifts.
  ///
  /// In en, this message translates to:
  /// **'DCS ({name}) is already added in the list for both shifts.'**
  String dcsAlreadyAddedBothShifts(String name);

  /// No description provided for @milchAnimalCount.
  ///
  /// In en, this message translates to:
  /// **'Milch Animal Count'**
  String get milchAnimalCount;

  /// No description provided for @count.
  ///
  /// In en, this message translates to:
  /// **'Count'**
  String get count;

  /// No description provided for @lineNo.
  ///
  /// In en, this message translates to:
  /// **'Line No'**
  String get lineNo;

  /// No description provided for @breed.
  ///
  /// In en, this message translates to:
  /// **'Breed'**
  String get breed;

  /// No description provided for @tankerNo.
  ///
  /// In en, this message translates to:
  /// **'Tanker No.'**
  String get tankerNo;

  /// No description provided for @tripNo.
  ///
  /// In en, this message translates to:
  /// **'Trip No.'**
  String get tripNo;

  /// No description provided for @fatPercent.
  ///
  /// In en, this message translates to:
  /// **'FAT%'**
  String get fatPercent;

  /// No description provided for @snfPercent.
  ///
  /// In en, this message translates to:
  /// **'SNF%'**
  String get snfPercent;

  /// No description provided for @fatKg.
  ///
  /// In en, this message translates to:
  /// **'FAT KG'**
  String get fatKg;

  /// No description provided for @snfKg.
  ///
  /// In en, this message translates to:
  /// **'SNF KG'**
  String get snfKg;

  /// No description provided for @temp.
  ///
  /// In en, this message translates to:
  /// **'Temp'**
  String get temp;

  /// No description provided for @onlyTodayDate.
  ///
  /// In en, this message translates to:
  /// **'Only today\'s date is allowed'**
  String get onlyTodayDate;

  /// No description provided for @pleaseSelectFromDate.
  ///
  /// In en, this message translates to:
  /// **'Please select from date'**
  String get pleaseSelectFromDate;

  /// No description provided for @recoQty.
  ///
  /// In en, this message translates to:
  /// **'Reco Qty'**
  String get recoQty;

  /// No description provided for @mp.
  ///
  /// In en, this message translates to:
  /// **'MP'**
  String get mp;

  /// No description provided for @incentive.
  ///
  /// In en, this message translates to:
  /// **'Incentive'**
  String get incentive;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @forgotPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your user ID to receive an OTP, then set a new PIN.'**
  String get forgotPasswordHint;

  /// No description provided for @resetPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Select a union on Login first, then reset using your current password.'**
  String get resetPasswordHint;

  /// No description provided for @getOtp.
  ///
  /// In en, this message translates to:
  /// **'Get OTP'**
  String get getOtp;

  /// No description provided for @otp.
  ///
  /// In en, this message translates to:
  /// **'OTP'**
  String get otp;

  /// No description provided for @newPin.
  ///
  /// In en, this message translates to:
  /// **'New PIN'**
  String get newPin;

  /// No description provided for @confirmPin.
  ///
  /// In en, this message translates to:
  /// **'Confirm PIN'**
  String get confirmPin;

  /// No description provided for @setPin.
  ///
  /// In en, this message translates to:
  /// **'Set PIN'**
  String get setPin;

  /// No description provided for @oldPassword.
  ///
  /// In en, this message translates to:
  /// **'Old Password'**
  String get oldPassword;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPassword;

  /// No description provided for @confirmNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm New Password'**
  String get confirmNewPassword;

  /// No description provided for @passwordUpdated.
  ///
  /// In en, this message translates to:
  /// **'Password updated'**
  String get passwordUpdated;

  /// No description provided for @addFarmer.
  ///
  /// In en, this message translates to:
  /// **'Add Farmer'**
  String get addFarmer;

  /// No description provided for @editFarmer.
  ///
  /// In en, this message translates to:
  /// **'Edit Farmer'**
  String get editFarmer;

  /// No description provided for @mpNumber.
  ///
  /// In en, this message translates to:
  /// **'Farmer No.'**
  String get mpNumber;

  /// No description provided for @mpName.
  ///
  /// In en, this message translates to:
  /// **'Farmer Name'**
  String get mpName;

  /// No description provided for @mpNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Farmer Name *'**
  String get mpNameRequired;

  /// No description provided for @mpNameHindi.
  ///
  /// In en, this message translates to:
  /// **'Farmer Name (Hindi)'**
  String get mpNameHindi;

  /// No description provided for @fatherName.
  ///
  /// In en, this message translates to:
  /// **'Father Name'**
  String get fatherName;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @age.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get age;

  /// No description provided for @janAadhaar.
  ///
  /// In en, this message translates to:
  /// **'Jan Aadhaar'**
  String get janAadhaar;

  /// No description provided for @janAadhaarRequired.
  ///
  /// In en, this message translates to:
  /// **'Jan Aadhaar *'**
  String get janAadhaarRequired;

  /// No description provided for @mobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Mobile'**
  String get mobileNumber;

  /// No description provided for @mobileRequired.
  ///
  /// In en, this message translates to:
  /// **'Mobile *'**
  String get mobileRequired;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @aadhaar.
  ///
  /// In en, this message translates to:
  /// **'Aadhaar'**
  String get aadhaar;

  /// No description provided for @bankIfsc.
  ///
  /// In en, this message translates to:
  /// **'Bank IFSC'**
  String get bankIfsc;

  /// No description provided for @bankIfscRequired.
  ///
  /// In en, this message translates to:
  /// **'Bank IFSC *'**
  String get bankIfscRequired;

  /// No description provided for @bankName.
  ///
  /// In en, this message translates to:
  /// **'Bank Name'**
  String get bankName;

  /// No description provided for @bankAccount.
  ///
  /// In en, this message translates to:
  /// **'Bank Account'**
  String get bankAccount;

  /// No description provided for @bankAccountRequired.
  ///
  /// In en, this message translates to:
  /// **'Bank Account *'**
  String get bankAccountRequired;

  /// No description provided for @inactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get inactive;

  /// No description provided for @locationMasters.
  ///
  /// In en, this message translates to:
  /// **'Location Masters'**
  String get locationMasters;

  /// No description provided for @casteCategory.
  ///
  /// In en, this message translates to:
  /// **'Caste Category'**
  String get casteCategory;

  /// No description provided for @district.
  ///
  /// In en, this message translates to:
  /// **'District'**
  String get district;

  /// No description provided for @zone.
  ///
  /// In en, this message translates to:
  /// **'Zone'**
  String get zone;

  /// No description provided for @block.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get block;

  /// No description provided for @revenueVillage.
  ///
  /// In en, this message translates to:
  /// **'Revenue Village'**
  String get revenueVillage;

  /// No description provided for @gramPanchayat.
  ///
  /// In en, this message translates to:
  /// **'Gram Panchayat'**
  String get gramPanchayat;

  /// No description provided for @panchayatSamiti.
  ///
  /// In en, this message translates to:
  /// **'Panchayat Samiti'**
  String get panchayatSamiti;

  /// No description provided for @vidhanSabha.
  ///
  /// In en, this message translates to:
  /// **'Vidhan Sabha'**
  String get vidhanSabha;

  /// No description provided for @searchByCodeOrName.
  ///
  /// In en, this message translates to:
  /// **'Search by code or name'**
  String get searchByCodeOrName;

  /// No description provided for @verifiedFarmer.
  ///
  /// In en, this message translates to:
  /// **'Verified Farmer'**
  String get verifiedFarmer;

  /// No description provided for @invalidate.
  ///
  /// In en, this message translates to:
  /// **'Invalidate'**
  String get invalidate;

  /// No description provided for @invalidateHint.
  ///
  /// In en, this message translates to:
  /// **'Select a farmer with verified Jan Aadhaar to invalidate.'**
  String get invalidateHint;

  /// No description provided for @enterOtp.
  ///
  /// In en, this message translates to:
  /// **'Enter OTP'**
  String get enterOtp;

  /// No description provided for @selectMember.
  ///
  /// In en, this message translates to:
  /// **'Select Member'**
  String get selectMember;

  /// No description provided for @purchaseRegister.
  ///
  /// In en, this message translates to:
  /// **'Purchase register'**
  String get purchaseRegister;

  /// No description provided for @noOfFarmers.
  ///
  /// In en, this message translates to:
  /// **'No. of farmers'**
  String get noOfFarmers;

  /// No description provided for @pleaseEnterFarmerCount.
  ///
  /// In en, this message translates to:
  /// **'Please enter farmer count'**
  String get pleaseEnterFarmerCount;

  /// No description provided for @addMorePurchaseImages.
  ///
  /// In en, this message translates to:
  /// **'Do you want to add more images to the purchase register?'**
  String get addMorePurchaseImages;

  /// No description provided for @updatePhoto.
  ///
  /// In en, this message translates to:
  /// **'Update photo'**
  String get updatePhoto;

  /// No description provided for @profilePhotoUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile photo updated'**
  String get profilePhotoUpdated;

  /// No description provided for @terminalSettings.
  ///
  /// In en, this message translates to:
  /// **'Terminal Settings'**
  String get terminalSettings;

  /// No description provided for @terminalSettingsHint.
  ///
  /// In en, this message translates to:
  /// **'Configure weighing scale and milk analyzer serial settings used by IoT milk collection.'**
  String get terminalSettingsHint;

  /// No description provided for @weighingScale.
  ///
  /// In en, this message translates to:
  /// **'Weighing Scale'**
  String get weighingScale;

  /// No description provided for @milkAnalyzer.
  ///
  /// In en, this message translates to:
  /// **'Milk Analyzer'**
  String get milkAnalyzer;

  /// No description provided for @brand.
  ///
  /// In en, this message translates to:
  /// **'Brand'**
  String get brand;

  /// No description provided for @baudRate.
  ///
  /// In en, this message translates to:
  /// **'Baud Rate'**
  String get baudRate;

  /// No description provided for @dataBits.
  ///
  /// In en, this message translates to:
  /// **'Data Bits'**
  String get dataBits;

  /// No description provided for @parity.
  ///
  /// In en, this message translates to:
  /// **'Parity'**
  String get parity;

  /// No description provided for @stopBits.
  ///
  /// In en, this message translates to:
  /// **'Stop Bits'**
  String get stopBits;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @pleaseSelectAllTerminalSettings.
  ///
  /// In en, this message translates to:
  /// **'Please select all terminal settings'**
  String get pleaseSelectAllTerminalSettings;

  /// No description provided for @terminalSettingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Terminal settings saved successfully'**
  String get terminalSettingsSaved;

  /// No description provided for @terminalSettingsReset.
  ///
  /// In en, this message translates to:
  /// **'Terminal settings reset successfully'**
  String get terminalSettingsReset;

  /// No description provided for @deviceConnection.
  ///
  /// In en, this message translates to:
  /// **'Device Connection'**
  String get deviceConnection;

  /// No description provided for @deviceConnectionHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a card to scan and save the Bluetooth MAC for the IoT mux (weight) or printer. Classic printers should be paired in system Bluetooth settings first.'**
  String get deviceConnectionHint;

  /// No description provided for @iotMux.
  ///
  /// In en, this message translates to:
  /// **'IOT Mux / Weight'**
  String get iotMux;

  /// No description provided for @printer.
  ///
  /// In en, this message translates to:
  /// **'Printer'**
  String get printer;

  /// No description provided for @mac.
  ///
  /// In en, this message translates to:
  /// **'Mac'**
  String get mac;

  /// No description provided for @notConnected.
  ///
  /// In en, this message translates to:
  /// **'Not Connected'**
  String get notConnected;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @selectIotMux.
  ///
  /// In en, this message translates to:
  /// **'Select IOT Mux'**
  String get selectIotMux;

  /// No description provided for @selectPrinter.
  ///
  /// In en, this message translates to:
  /// **'Select Printer'**
  String get selectPrinter;

  /// No description provided for @scanDevices.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get scanDevices;

  /// No description provided for @scanningDevices.
  ///
  /// In en, this message translates to:
  /// **'Scanning...'**
  String get scanningDevices;

  /// No description provided for @scanFinished.
  ///
  /// In en, this message translates to:
  /// **'Scan finished'**
  String get scanFinished;

  /// No description provided for @noDevicesFound.
  ///
  /// In en, this message translates to:
  /// **'No devices found'**
  String get noDevicesFound;

  /// No description provided for @pleaseConnectIotMux.
  ///
  /// In en, this message translates to:
  /// **'Please connect IOT Mux'**
  String get pleaseConnectIotMux;

  /// No description provided for @bluetoothNotSupported.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth not supported on this device'**
  String get bluetoothNotSupported;

  /// No description provided for @enableBluetooth.
  ///
  /// In en, this message translates to:
  /// **'Please enable Bluetooth'**
  String get enableBluetooth;

  /// No description provided for @bluetoothPermissionsRequired.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth permissions are required to identify paired devices'**
  String get bluetoothPermissionsRequired;

  /// No description provided for @bleAndroidOnly.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth device pairing is only available on Android'**
  String get bleAndroidOnly;

  /// No description provided for @bleMemoryCleared.
  ///
  /// In en, this message translates to:
  /// **'App memory cleared. To unpair completely, please remove from System Settings.'**
  String get bleMemoryCleared;

  /// No description provided for @addressNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Address not configured'**
  String get addressNotConfigured;

  /// No description provided for @pairBluetoothDevices.
  ///
  /// In en, this message translates to:
  /// **'Pair Bluetooth devices'**
  String get pairBluetoothDevices;

  /// No description provided for @iotMilkCollection.
  ///
  /// In en, this message translates to:
  /// **'IoT Milk Collection'**
  String get iotMilkCollection;

  /// No description provided for @liveReadings.
  ///
  /// In en, this message translates to:
  /// **'Live readings'**
  String get liveReadings;

  /// No description provided for @tare.
  ///
  /// In en, this message translates to:
  /// **'Tare'**
  String get tare;

  /// No description provided for @reconnectMux.
  ///
  /// In en, this message translates to:
  /// **'Reconnect MUX'**
  String get reconnectMux;

  /// No description provided for @muxReady.
  ///
  /// In en, this message translates to:
  /// **'MUX ready'**
  String get muxReady;

  /// No description provided for @muxDisconnected.
  ///
  /// In en, this message translates to:
  /// **'MUX disconnected'**
  String get muxDisconnected;

  /// No description provided for @negativeWeightDetected.
  ///
  /// In en, this message translates to:
  /// **'Negative weight detected. Please tare the scale.'**
  String get negativeWeightDetected;

  /// No description provided for @deleteIotCollectionConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete collection for selected farmer?'**
  String get deleteIotCollectionConfirm;

  /// No description provided for @dataAddedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Data added successfully'**
  String get dataAddedSuccessfully;

  /// No description provided for @slipPrintedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Slip printed successfully'**
  String get slipPrintedSuccessfully;

  /// No description provided for @slipPrintFailed.
  ///
  /// In en, this message translates to:
  /// **'Printing failed. Check printer connection.'**
  String get slipPrintFailed;

  /// No description provided for @printerNotPaired.
  ///
  /// In en, this message translates to:
  /// **'Printer not paired. Slip skipped.'**
  String get printerNotPaired;

  /// No description provided for @muxConnectionLost.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth connection lost. Check MUX and reconnect.'**
  String get muxConnectionLost;

  /// No description provided for @shiftTimeOver.
  ///
  /// In en, this message translates to:
  /// **'Shift time is over. Please restart collection.'**
  String get shiftTimeOver;

  /// No description provided for @rpVlcList.
  ///
  /// In en, this message translates to:
  /// **'RP VLC List'**
  String get rpVlcList;

  /// No description provided for @zoneReport.
  ///
  /// In en, this message translates to:
  /// **'Zone Report'**
  String get zoneReport;

  /// No description provided for @zoneViewSummary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get zoneViewSummary;

  /// No description provided for @zoneViewRouteWise.
  ///
  /// In en, this message translates to:
  /// **'Route-wise'**
  String get zoneViewRouteWise;

  /// No description provided for @asOnDate.
  ///
  /// In en, this message translates to:
  /// **'As on date'**
  String get asOnDate;

  /// No description provided for @bmcUploader.
  ///
  /// In en, this message translates to:
  /// **'BMC Uploader'**
  String get bmcUploader;

  /// No description provided for @opBal.
  ///
  /// In en, this message translates to:
  /// **'OP Bal'**
  String get opBal;

  /// No description provided for @dispatchQty.
  ///
  /// In en, this message translates to:
  /// **'Dispatch Qty'**
  String get dispatchQty;

  /// No description provided for @localSaleQty.
  ///
  /// In en, this message translates to:
  /// **'Local Sale Qty'**
  String get localSaleQty;

  /// No description provided for @unpost.
  ///
  /// In en, this message translates to:
  /// **'Unpost'**
  String get unpost;

  /// No description provided for @unpostConfirm.
  ///
  /// In en, this message translates to:
  /// **'Unpost data for'**
  String get unpostConfirm;

  /// No description provided for @tapToUnpost.
  ///
  /// In en, this message translates to:
  /// **'Tap to unpost'**
  String get tapToUnpost;

  /// No description provided for @vlcZoneList.
  ///
  /// In en, this message translates to:
  /// **'VLC Zone List'**
  String get vlcZoneList;

  /// No description provided for @farmerCount.
  ///
  /// In en, this message translates to:
  /// **'Farmers'**
  String get farmerCount;

  /// No description provided for @noProfileData.
  ///
  /// In en, this message translates to:
  /// **'No profile data found'**
  String get noProfileData;

  /// No description provided for @viewOnMap.
  ///
  /// In en, this message translates to:
  /// **'View on map'**
  String get viewOnMap;

  /// No description provided for @locationNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Location not available'**
  String get locationNotAvailable;

  /// No description provided for @unableToOpenMaps.
  ///
  /// In en, this message translates to:
  /// **'Unable to open maps'**
  String get unableToOpenMaps;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @bank.
  ///
  /// In en, this message translates to:
  /// **'Bank'**
  String get bank;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @bmcMcc.
  ///
  /// In en, this message translates to:
  /// **'BMC / MCC'**
  String get bmcMcc;

  /// No description provided for @isBmc.
  ///
  /// In en, this message translates to:
  /// **'Is BMC'**
  String get isBmc;

  /// No description provided for @supervisorRp.
  ///
  /// In en, this message translates to:
  /// **'Supervisor / RP'**
  String get supervisorRp;

  /// No description provided for @pan.
  ///
  /// In en, this message translates to:
  /// **'PAN'**
  String get pan;

  /// No description provided for @currentBank.
  ///
  /// In en, this message translates to:
  /// **'Current bank'**
  String get currentBank;

  /// No description provided for @currentAccount.
  ///
  /// In en, this message translates to:
  /// **'Current A/C'**
  String get currentAccount;

  /// No description provided for @savingBank.
  ///
  /// In en, this message translates to:
  /// **'Saving bank'**
  String get savingBank;

  /// No description provided for @savingAccount.
  ///
  /// In en, this message translates to:
  /// **'Saving A/C'**
  String get savingAccount;

  /// No description provided for @na.
  ///
  /// In en, this message translates to:
  /// **'N/A'**
  String get na;

  /// No description provided for @code.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get code;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @actual.
  ///
  /// In en, this message translates to:
  /// **'Actual'**
  String get actual;

  /// No description provided for @dcsQty.
  ///
  /// In en, this message translates to:
  /// **'DCS Qty'**
  String get dcsQty;

  /// No description provided for @qtyKg.
  ///
  /// In en, this message translates to:
  /// **'Qty(kg)'**
  String get qtyKg;

  /// No description provided for @ownQty.
  ///
  /// In en, this message translates to:
  /// **'Own Qty'**
  String get ownQty;

  /// No description provided for @balance.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get balance;

  /// No description provided for @selectTripNumber.
  ///
  /// In en, this message translates to:
  /// **'Select Trip Number'**
  String get selectTripNumber;

  /// No description provided for @newTrip.
  ///
  /// In en, this message translates to:
  /// **'New Trip'**
  String get newTrip;

  /// No description provided for @enterSampleCount.
  ///
  /// In en, this message translates to:
  /// **'No. of samples'**
  String get enterSampleCount;

  /// No description provided for @pleaseEnterSampleCount.
  ///
  /// In en, this message translates to:
  /// **'Please enter value for no. of samples.'**
  String get pleaseEnterSampleCount;

  /// No description provided for @selectRoute.
  ///
  /// In en, this message translates to:
  /// **'Select Route'**
  String get selectRoute;

  /// No description provided for @searchRoute.
  ///
  /// In en, this message translates to:
  /// **'Search route'**
  String get searchRoute;

  /// No description provided for @shortQty.
  ///
  /// In en, this message translates to:
  /// **'Short Qty'**
  String get shortQty;

  /// No description provided for @trip.
  ///
  /// In en, this message translates to:
  /// **'Trip'**
  String get trip;

  /// No description provided for @noInternet.
  ///
  /// In en, this message translates to:
  /// **'Check your internet connection'**
  String get noInternet;

  /// No description provided for @offlineCachedUnions.
  ///
  /// In en, this message translates to:
  /// **'Showing saved unions (offline)'**
  String get offlineCachedUnions;

  /// No description provided for @pleaseEnterUserId.
  ///
  /// In en, this message translates to:
  /// **'Please enter user ID'**
  String get pleaseEnterUserId;

  /// No description provided for @pleaseEnterPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter password'**
  String get pleaseEnterPassword;

  /// No description provided for @pleaseEnterOtp.
  ///
  /// In en, this message translates to:
  /// **'Please enter OTP'**
  String get pleaseEnterOtp;

  /// No description provided for @pleaseEnterPin.
  ///
  /// In en, this message translates to:
  /// **'Please enter PIN'**
  String get pleaseEnterPin;

  /// No description provided for @pleaseConfirmPin.
  ///
  /// In en, this message translates to:
  /// **'Please confirm PIN'**
  String get pleaseConfirmPin;

  /// No description provided for @pleaseEnterOldPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter old password'**
  String get pleaseEnterOldPassword;

  /// No description provided for @pleaseEnterNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter new password'**
  String get pleaseEnterNewPassword;

  /// No description provided for @pleaseConfirmNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Please confirm new password'**
  String get pleaseConfirmNewPassword;

  /// No description provided for @unauthorizedUserType.
  ///
  /// In en, this message translates to:
  /// **'Unauthorized user type'**
  String get unauthorizedUserType;

  /// No description provided for @invalidLoginCredentials.
  ///
  /// In en, this message translates to:
  /// **'Invalid login credentials'**
  String get invalidLoginCredentials;

  /// No description provided for @unableToLoadUnions.
  ///
  /// In en, this message translates to:
  /// **'Unable to load unions'**
  String get unableToLoadUnions;

  /// No description provided for @pleaseSelectFromAndToDate.
  ///
  /// In en, this message translates to:
  /// **'Please select from and to date'**
  String get pleaseSelectFromAndToDate;

  /// No description provided for @pleaseSelectToDate.
  ///
  /// In en, this message translates to:
  /// **'Please select to date'**
  String get pleaseSelectToDate;

  /// No description provided for @pleaseSelectDate.
  ///
  /// In en, this message translates to:
  /// **'Please select date'**
  String get pleaseSelectDate;

  /// No description provided for @pleaseSelectRoute.
  ///
  /// In en, this message translates to:
  /// **'Please select route'**
  String get pleaseSelectRoute;

  /// No description provided for @pleaseSelectReportType.
  ///
  /// In en, this message translates to:
  /// **'Please select report type'**
  String get pleaseSelectReportType;

  /// No description provided for @selectFromDateFirst.
  ///
  /// In en, this message translates to:
  /// **'Select From Date first'**
  String get selectFromDateFirst;

  /// No description provided for @notAllowedToUpdateDate.
  ///
  /// In en, this message translates to:
  /// **'Not allowed to update date'**
  String get notAllowedToUpdateDate;

  /// No description provided for @billFileNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Bill file not available'**
  String get billFileNotAvailable;

  /// No description provided for @noRoutesFound.
  ///
  /// In en, this message translates to:
  /// **'No routes found'**
  String get noRoutesFound;

  /// No description provided for @noDataFound.
  ///
  /// In en, this message translates to:
  /// **'No data found'**
  String get noDataFound;

  /// No description provided for @loadingFarmers.
  ///
  /// In en, this message translates to:
  /// **'Loading farmers...'**
  String get loadingFarmers;

  /// No description provided for @loadingVlcList.
  ///
  /// In en, this message translates to:
  /// **'Loading VLC list...'**
  String get loadingVlcList;

  /// No description provided for @customerCareNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Customer care not available'**
  String get customerCareNotAvailable;

  /// No description provided for @vlcCodeNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'VLC code not available'**
  String get vlcCodeNotAvailable;

  /// No description provided for @attachmentNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Attachment not available'**
  String get attachmentNotAvailable;

  /// No description provided for @notificationNotFound.
  ///
  /// In en, this message translates to:
  /// **'Notification not found'**
  String get notificationNotFound;

  /// No description provided for @unableToLoadDcsProfile.
  ///
  /// In en, this message translates to:
  /// **'Unable to load DCS profile'**
  String get unableToLoadDcsProfile;

  /// No description provided for @pleaseEnableLocation.
  ///
  /// In en, this message translates to:
  /// **'Please enable location services'**
  String get pleaseEnableLocation;

  /// No description provided for @locationPermissionRequired.
  ///
  /// In en, this message translates to:
  /// **'Location permission required'**
  String get locationPermissionRequired;

  /// No description provided for @unableToGenerateOtp.
  ///
  /// In en, this message translates to:
  /// **'Unable to generate OTP'**
  String get unableToGenerateOtp;

  /// No description provided for @unableToResetPassword.
  ///
  /// In en, this message translates to:
  /// **'Unable to reset password'**
  String get unableToResetPassword;

  /// No description provided for @pinsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'PINs do not match'**
  String get pinsDoNotMatch;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @pleaseSelectFarmer.
  ///
  /// In en, this message translates to:
  /// **'Please select farmer'**
  String get pleaseSelectFarmer;

  /// No description provided for @pleaseFillQuantity.
  ///
  /// In en, this message translates to:
  /// **'Please fill quantity'**
  String get pleaseFillQuantity;

  /// No description provided for @pleaseSelectMpCode.
  ///
  /// In en, this message translates to:
  /// **'Please select MP code'**
  String get pleaseSelectMpCode;

  /// No description provided for @dcs.
  ///
  /// In en, this message translates to:
  /// **'DCS'**
  String get dcs;

  /// No description provided for @vehicleNo.
  ///
  /// In en, this message translates to:
  /// **'Vehicle No.'**
  String get vehicleNo;

  /// No description provided for @selectTanker.
  ///
  /// In en, this message translates to:
  /// **'Select Tanker'**
  String get selectTanker;

  /// No description provided for @pleaseMapRouteWithDcs.
  ///
  /// In en, this message translates to:
  /// **'Please map Route with DCS'**
  String get pleaseMapRouteWithDcs;

  /// No description provided for @searchTanker.
  ///
  /// In en, this message translates to:
  /// **'Search tanker'**
  String get searchTanker;

  /// No description provided for @latestLocation.
  ///
  /// In en, this message translates to:
  /// **'Latest location'**
  String get latestLocation;

  /// No description provided for @locationHistory.
  ///
  /// In en, this message translates to:
  /// **'Location history'**
  String get locationHistory;

  /// No description provided for @latitude.
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get latitude;

  /// No description provided for @longitude.
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get longitude;

  /// No description provided for @ignition.
  ///
  /// In en, this message translates to:
  /// **'Ignition'**
  String get ignition;

  /// No description provided for @ignitionOn.
  ///
  /// In en, this message translates to:
  /// **'ON'**
  String get ignitionOn;

  /// No description provided for @ignitionOff.
  ///
  /// In en, this message translates to:
  /// **'OFF'**
  String get ignitionOff;

  /// No description provided for @direction.
  ///
  /// In en, this message translates to:
  /// **'Direction'**
  String get direction;

  /// No description provided for @liveUpdating.
  ///
  /// In en, this message translates to:
  /// **'Live updating (every 2 min while ignition is ON)'**
  String get liveUpdating;

  /// No description provided for @society.
  ///
  /// In en, this message translates to:
  /// **'Society'**
  String get society;

  /// No description provided for @period.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get period;

  /// No description provided for @userLabel.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get userLabel;

  /// No description provided for @mpCode.
  ///
  /// In en, this message translates to:
  /// **'MP Code'**
  String get mpCode;

  /// No description provided for @dcsCode.
  ///
  /// In en, this message translates to:
  /// **'DCS Code'**
  String get dcsCode;

  /// No description provided for @dcsName.
  ///
  /// In en, this message translates to:
  /// **'DCS Name'**
  String get dcsName;

  /// No description provided for @accountNo.
  ///
  /// In en, this message translates to:
  /// **'Account No'**
  String get accountNo;

  /// No description provided for @ifsc.
  ///
  /// In en, this message translates to:
  /// **'IFSC'**
  String get ifsc;

  /// No description provided for @farmerCode.
  ///
  /// In en, this message translates to:
  /// **'Farmer Code'**
  String get farmerCode;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get month;

  /// No description provided for @incentiveRate.
  ///
  /// In en, this message translates to:
  /// **'Incentive Rate'**
  String get incentiveRate;

  /// No description provided for @incentiveAmt.
  ///
  /// In en, this message translates to:
  /// **'Incentive Amt'**
  String get incentiveAmt;

  /// No description provided for @milkType.
  ///
  /// In en, this message translates to:
  /// **'Milk Type'**
  String get milkType;

  /// No description provided for @milkMix.
  ///
  /// In en, this message translates to:
  /// **'Mix'**
  String get milkMix;

  /// No description provided for @milkBuffalo.
  ///
  /// In en, this message translates to:
  /// **'Buffalo'**
  String get milkBuffalo;

  /// No description provided for @milkCow.
  ///
  /// In en, this message translates to:
  /// **'Cow'**
  String get milkCow;

  /// No description provided for @milkDetails.
  ///
  /// In en, this message translates to:
  /// **'Milk Details'**
  String get milkDetails;

  /// No description provided for @samples.
  ///
  /// In en, this message translates to:
  /// **'Samples'**
  String get samples;

  /// No description provided for @deleteCollectionConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete collection for selected farmer / milk type?'**
  String get deleteCollectionConfirm;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'ALL'**
  String get all;

  /// No description provided for @records.
  ///
  /// In en, this message translates to:
  /// **'Records'**
  String get records;

  /// No description provided for @product.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get product;

  /// No description provided for @selectProduct.
  ///
  /// In en, this message translates to:
  /// **'Select Product'**
  String get selectProduct;

  /// No description provided for @searchProduct.
  ///
  /// In en, this message translates to:
  /// **'Search product'**
  String get searchProduct;

  /// No description provided for @noProductsFound.
  ///
  /// In en, this message translates to:
  /// **'No products found'**
  String get noProductsFound;

  /// No description provided for @addRequest.
  ///
  /// In en, this message translates to:
  /// **'Add Request'**
  String get addRequest;

  /// No description provided for @editRequest.
  ///
  /// In en, this message translates to:
  /// **'Edit Request'**
  String get editRequest;

  /// No description provided for @addSale.
  ///
  /// In en, this message translates to:
  /// **'Add Sale'**
  String get addSale;

  /// No description provided for @editSale.
  ///
  /// In en, this message translates to:
  /// **'Edit Sale'**
  String get editSale;

  /// No description provided for @deleteRequestConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this product/medicine request?'**
  String get deleteRequestConfirm;

  /// No description provided for @deleteSaleConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this farmer sale?'**
  String get deleteSaleConfirm;

  /// No description provided for @deleteServiceRequestConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this service request?'**
  String get deleteServiceRequestConfirm;

  /// No description provided for @requestDetails.
  ///
  /// In en, this message translates to:
  /// **'Request Details'**
  String get requestDetails;

  /// No description provided for @item.
  ///
  /// In en, this message translates to:
  /// **'Item'**
  String get item;

  /// No description provided for @selectItem.
  ///
  /// In en, this message translates to:
  /// **'Select Item'**
  String get selectItem;

  /// No description provided for @searchItem.
  ///
  /// In en, this message translates to:
  /// **'Search item'**
  String get searchItem;

  /// No description provided for @noItemsFound.
  ///
  /// In en, this message translates to:
  /// **'No items found'**
  String get noItemsFound;

  /// No description provided for @export.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get export;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @itemCode.
  ///
  /// In en, this message translates to:
  /// **'Item Code'**
  String get itemCode;

  /// No description provided for @itemDescription.
  ///
  /// In en, this message translates to:
  /// **'Item Description'**
  String get itemDescription;

  /// No description provided for @saleQty.
  ///
  /// In en, this message translates to:
  /// **'Sale Qty'**
  String get saleQty;

  /// No description provided for @requestQty.
  ///
  /// In en, this message translates to:
  /// **'Request Qty'**
  String get requestQty;

  /// No description provided for @balanceQty.
  ///
  /// In en, this message translates to:
  /// **'Balance Qty'**
  String get balanceQty;

  /// No description provided for @opQty.
  ///
  /// In en, this message translates to:
  /// **'OP Qty'**
  String get opQty;

  /// No description provided for @receiveQty.
  ///
  /// In en, this message translates to:
  /// **'Receive Qty'**
  String get receiveQty;

  /// No description provided for @farmerSaleQty.
  ///
  /// In en, this message translates to:
  /// **'Farmer Sale'**
  String get farmerSaleQty;

  /// No description provided for @sno.
  ///
  /// In en, this message translates to:
  /// **'S.No'**
  String get sno;

  /// No description provided for @docDate.
  ///
  /// In en, this message translates to:
  /// **'Doc Date'**
  String get docDate;

  /// No description provided for @docType.
  ///
  /// In en, this message translates to:
  /// **'Doc Type'**
  String get docType;

  /// No description provided for @sourceCode.
  ///
  /// In en, this message translates to:
  /// **'Source Code'**
  String get sourceCode;

  /// No description provided for @narration.
  ///
  /// In en, this message translates to:
  /// **'Narration'**
  String get narration;

  /// No description provided for @zoneCode.
  ///
  /// In en, this message translates to:
  /// **'Zone Code'**
  String get zoneCode;

  /// No description provided for @zoneName.
  ///
  /// In en, this message translates to:
  /// **'Zone Name'**
  String get zoneName;

  /// No description provided for @mpCount.
  ///
  /// In en, this message translates to:
  /// **'MP Count'**
  String get mpCount;

  /// No description provided for @incentiveQty.
  ///
  /// In en, this message translates to:
  /// **'Incentive Qty'**
  String get incentiveQty;

  /// No description provided for @routeName.
  ///
  /// In en, this message translates to:
  /// **'Route Name'**
  String get routeName;

  /// No description provided for @retestingFat.
  ///
  /// In en, this message translates to:
  /// **'Retesting FAT'**
  String get retestingFat;

  /// No description provided for @retestingSnf.
  ///
  /// In en, this message translates to:
  /// **'Retesting SNF'**
  String get retestingSnf;

  /// No description provided for @bmcNo.
  ///
  /// In en, this message translates to:
  /// **'BMC No'**
  String get bmcNo;

  /// No description provided for @mccName.
  ///
  /// In en, this message translates to:
  /// **'MCC Name'**
  String get mccName;

  /// No description provided for @sealNo.
  ///
  /// In en, this message translates to:
  /// **'Seal No'**
  String get sealNo;

  /// No description provided for @arrival.
  ///
  /// In en, this message translates to:
  /// **'Arrival'**
  String get arrival;

  /// No description provided for @dispatch.
  ///
  /// In en, this message translates to:
  /// **'Dispatch'**
  String get dispatch;

  /// No description provided for @gaze.
  ///
  /// In en, this message translates to:
  /// **'Gaze'**
  String get gaze;

  /// No description provided for @sample.
  ///
  /// In en, this message translates to:
  /// **'Sample'**
  String get sample;

  /// No description provided for @sampleNo.
  ///
  /// In en, this message translates to:
  /// **'Sample No'**
  String get sampleNo;

  /// No description provided for @paymentCycle.
  ///
  /// In en, this message translates to:
  /// **'Payment Cycle'**
  String get paymentCycle;

  /// No description provided for @avgFat.
  ///
  /// In en, this message translates to:
  /// **'Avg FAT'**
  String get avgFat;

  /// No description provided for @avgSnf.
  ///
  /// In en, this message translates to:
  /// **'Avg SNF'**
  String get avgSnf;

  /// No description provided for @truckSheetSno.
  ///
  /// In en, this message translates to:
  /// **'Truck Sheet S.No'**
  String get truckSheetSno;

  /// No description provided for @driver.
  ///
  /// In en, this message translates to:
  /// **'Driver'**
  String get driver;

  /// No description provided for @lastBmcSeal.
  ///
  /// In en, this message translates to:
  /// **'Last BMC Seal'**
  String get lastBmcSeal;

  /// No description provided for @section.
  ///
  /// In en, this message translates to:
  /// **'Section'**
  String get section;

  /// No description provided for @clr.
  ///
  /// In en, this message translates to:
  /// **'CLR'**
  String get clr;

  /// No description provided for @approveQty.
  ///
  /// In en, this message translates to:
  /// **'Approve Qty'**
  String get approveQty;

  /// No description provided for @jaName.
  ///
  /// In en, this message translates to:
  /// **'JA Name'**
  String get jaName;

  /// No description provided for @jaMobile.
  ///
  /// In en, this message translates to:
  /// **'JA Mobile'**
  String get jaMobile;

  /// No description provided for @jaAccountNo.
  ///
  /// In en, this message translates to:
  /// **'JA Account No'**
  String get jaAccountNo;

  /// No description provided for @jaIfsc.
  ///
  /// In en, this message translates to:
  /// **'JA IFSC'**
  String get jaIfsc;

  /// No description provided for @jaBankName.
  ///
  /// In en, this message translates to:
  /// **'JA Bank Name'**
  String get jaBankName;

  /// No description provided for @jaVerify.
  ///
  /// In en, this message translates to:
  /// **'JA Verify'**
  String get jaVerify;

  /// No description provided for @mcc.
  ///
  /// In en, this message translates to:
  /// **'MCC'**
  String get mcc;

  /// No description provided for @typeLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get typeLabel;

  /// No description provided for @routeCode.
  ///
  /// In en, this message translates to:
  /// **'Route Code'**
  String get routeCode;

  /// No description provided for @ownBmc.
  ///
  /// In en, this message translates to:
  /// **'Own BMC'**
  String get ownBmc;

  /// No description provided for @localSale.
  ///
  /// In en, this message translates to:
  /// **'Local Sale'**
  String get localSale;

  /// No description provided for @number.
  ///
  /// In en, this message translates to:
  /// **'Number'**
  String get number;

  /// No description provided for @toConnector.
  ///
  /// In en, this message translates to:
  /// **'to'**
  String get toConnector;

  /// No description provided for @farmerMonthlyReport.
  ///
  /// In en, this message translates to:
  /// **'Farmer Monthly Report'**
  String get farmerMonthlyReport;

  /// No description provided for @dbtFarmerMonthly.
  ///
  /// In en, this message translates to:
  /// **'DBT Farmer Monthly'**
  String get dbtFarmerMonthly;

  /// No description provided for @selectFromDateToLoadRegister.
  ///
  /// In en, this message translates to:
  /// **'Select from date to load register'**
  String get selectFromDateToLoadRegister;

  /// No description provided for @selectFromDateToLoadReport.
  ///
  /// In en, this message translates to:
  /// **'Select from date to load report'**
  String get selectFromDateToLoadReport;

  /// No description provided for @selectFromDateToLoadFarmers.
  ///
  /// In en, this message translates to:
  /// **'Select from date to load farmers'**
  String get selectFromDateToLoadFarmers;

  /// No description provided for @noFarmersFound.
  ///
  /// In en, this message translates to:
  /// **'No farmers found'**
  String get noFarmersFound;

  /// No description provided for @noSummaryRecords.
  ///
  /// In en, this message translates to:
  /// **'No summary records'**
  String get noSummaryRecords;

  /// No description provided for @noStatusFound.
  ///
  /// In en, this message translates to:
  /// **'No Status found'**
  String get noStatusFound;

  /// No description provided for @serviceType.
  ///
  /// In en, this message translates to:
  /// **'Service Type'**
  String get serviceType;

  /// No description provided for @actualQty.
  ///
  /// In en, this message translates to:
  /// **'Actual Qty'**
  String get actualQty;

  /// No description provided for @billedQty.
  ///
  /// In en, this message translates to:
  /// **'Billed Qty'**
  String get billedQty;

  /// No description provided for @quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantity;

  /// No description provided for @enterQuantity.
  ///
  /// In en, this message translates to:
  /// **'Enter quantity'**
  String get enterQuantity;

  /// No description provided for @summary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get summary;

  /// No description provided for @dbtEntryLocked.
  ///
  /// In en, this message translates to:
  /// **'Entry is locked for this payment cycle (Reco status).'**
  String get dbtEntryLocked;

  /// No description provided for @pleaseConfirmApproval.
  ///
  /// In en, this message translates to:
  /// **'Please confirm approval.'**
  String get pleaseConfirmApproval;

  /// No description provided for @approveDbtConfirm.
  ///
  /// In en, this message translates to:
  /// **'Do you want to approve DBT for this cycle?'**
  String get approveDbtConfirm;

  /// No description provided for @call.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get call;

  /// No description provided for @shiftSummary.
  ///
  /// In en, this message translates to:
  /// **'Shift Summary'**
  String get shiftSummary;

  /// No description provided for @payeeName.
  ///
  /// In en, this message translates to:
  /// **'Payee Name'**
  String get payeeName;

  /// No description provided for @accountNoShort.
  ///
  /// In en, this message translates to:
  /// **'A/C No.'**
  String get accountNoShort;

  /// No description provided for @personal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get personal;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @address1.
  ///
  /// In en, this message translates to:
  /// **'Address 1'**
  String get address1;

  /// No description provided for @address2.
  ///
  /// In en, this message translates to:
  /// **'Address 2'**
  String get address2;

  /// No description provided for @amcuDetails.
  ///
  /// In en, this message translates to:
  /// **'AMCU Details'**
  String get amcuDetails;

  /// No description provided for @milkAnalyzerAvailability.
  ///
  /// In en, this message translates to:
  /// **'Milk Analyzer availability'**
  String get milkAnalyzerAvailability;

  /// No description provided for @weighingMachineAvailability.
  ///
  /// In en, this message translates to:
  /// **'Weighing Machine availability'**
  String get weighingMachineAvailability;

  /// No description provided for @available.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get available;

  /// No description provided for @notAvailable.
  ///
  /// In en, this message translates to:
  /// **'Not Available'**
  String get notAvailable;

  /// No description provided for @milkAnalyzerBrand.
  ///
  /// In en, this message translates to:
  /// **'Milk Analyzer Brand'**
  String get milkAnalyzerBrand;

  /// No description provided for @weighingMachineBrand.
  ///
  /// In en, this message translates to:
  /// **'Weighing Machine Brand'**
  String get weighingMachineBrand;

  /// No description provided for @serialNumber.
  ///
  /// In en, this message translates to:
  /// **'Serial Number'**
  String get serialNumber;

  /// No description provided for @extra1.
  ///
  /// In en, this message translates to:
  /// **'Extra 1'**
  String get extra1;

  /// No description provided for @extra2.
  ///
  /// In en, this message translates to:
  /// **'Extra 2'**
  String get extra2;

  /// No description provided for @extra3.
  ///
  /// In en, this message translates to:
  /// **'Extra 3'**
  String get extra3;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take Photo'**
  String get takePhoto;

  /// No description provided for @amcuDetailsUpdated.
  ///
  /// In en, this message translates to:
  /// **'AMCU details updated successfully'**
  String get amcuDetailsUpdated;

  /// No description provided for @pleaseSelectMilkAnalyzerAvailability.
  ///
  /// In en, this message translates to:
  /// **'Please select Milk Analyzer availability'**
  String get pleaseSelectMilkAnalyzerAvailability;

  /// No description provided for @pleaseSelectWeighingAvailability.
  ///
  /// In en, this message translates to:
  /// **'Please select Weighing Machine availability'**
  String get pleaseSelectWeighingAvailability;

  /// No description provided for @selectMilkAnalyzerBrand.
  ///
  /// In en, this message translates to:
  /// **'Select Milk Analyzer brand'**
  String get selectMilkAnalyzerBrand;

  /// No description provided for @enterMilkAnalyzerSerial.
  ///
  /// In en, this message translates to:
  /// **'Enter Milk Analyzer serial number'**
  String get enterMilkAnalyzerSerial;

  /// No description provided for @uploadMilkAnalyzerImage.
  ///
  /// In en, this message translates to:
  /// **'Upload Milk Analyzer image'**
  String get uploadMilkAnalyzerImage;

  /// No description provided for @selectWeighingBrand.
  ///
  /// In en, this message translates to:
  /// **'Select Weighing Machine brand'**
  String get selectWeighingBrand;

  /// No description provided for @enterWeighingSerial.
  ///
  /// In en, this message translates to:
  /// **'Enter Weighing serial number'**
  String get enterWeighingSerial;

  /// No description provided for @uploadWeighingImage.
  ///
  /// In en, this message translates to:
  /// **'Upload Weighing Machine image'**
  String get uploadWeighingImage;

  /// No description provided for @arriveTime.
  ///
  /// In en, this message translates to:
  /// **'Arrive Time'**
  String get arriveTime;

  /// No description provided for @dispatchTime.
  ///
  /// In en, this message translates to:
  /// **'Dispatch Time'**
  String get dispatchTime;

  /// No description provided for @lastBmc.
  ///
  /// In en, this message translates to:
  /// **'Last BMC'**
  String get lastBmc;

  /// No description provided for @partialDispatch.
  ///
  /// In en, this message translates to:
  /// **'Partial Dispatch'**
  String get partialDispatch;

  /// No description provided for @milkNotPicked.
  ///
  /// In en, this message translates to:
  /// **'Milk Not Picked'**
  String get milkNotPicked;

  /// No description provided for @noClusterDcs.
  ///
  /// In en, this message translates to:
  /// **'No Cluster DCS'**
  String get noClusterDcs;

  /// No description provided for @collectionPostedLocked.
  ///
  /// In en, this message translates to:
  /// **'This collection is posted and locked'**
  String get collectionPostedLocked;

  /// No description provided for @bmcEntryWindowExpired.
  ///
  /// In en, this message translates to:
  /// **'BMC entry time window has expired'**
  String get bmcEntryWindowExpired;

  /// No description provided for @pleaseSelectArrivalTime.
  ///
  /// In en, this message translates to:
  /// **'Please Select Arrival Time'**
  String get pleaseSelectArrivalTime;

  /// No description provided for @pleaseSelectDispatchTime.
  ///
  /// In en, this message translates to:
  /// **'Please Select Dispatch Time'**
  String get pleaseSelectDispatchTime;

  /// No description provided for @pleaseEnterSealNo.
  ///
  /// In en, this message translates to:
  /// **'Please Enter Seal No.'**
  String get pleaseEnterSealNo;

  /// No description provided for @missingSampleNumbers.
  ///
  /// In en, this message translates to:
  /// **'Missing sample numbers in the sequence'**
  String get missingSampleNumbers;

  /// No description provided for @phoneTimeMismatch.
  ///
  /// In en, this message translates to:
  /// **'Your phone\'s date and time do not match the actual time.\n\nPhone time: {phone}\nActual time: {server}\n\nPlease update your device time and try again.'**
  String phoneTimeMismatch(String phone, String server);

  /// No description provided for @locked.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get locked;

  /// No description provided for @bmcCollectionSaved.
  ///
  /// In en, this message translates to:
  /// **'BMC collection saved'**
  String get bmcCollectionSaved;

  /// No description provided for @bmcCollectionPosted.
  ///
  /// In en, this message translates to:
  /// **'BMC collection posted'**
  String get bmcCollectionPosted;

  /// No description provided for @collectionAlreadyPosted.
  ///
  /// In en, this message translates to:
  /// **'Collection already posted'**
  String get collectionAlreadyPosted;

  /// No description provided for @pleaseAddCompleteTrip.
  ///
  /// In en, this message translates to:
  /// **'Please add at least one complete trip'**
  String get pleaseAddCompleteTrip;

  /// No description provided for @unableToPostMissingPk.
  ///
  /// In en, this message translates to:
  /// **'Unable to post — missing PK ID'**
  String get unableToPostMissingPk;

  /// No description provided for @aadhaarNumber.
  ///
  /// In en, this message translates to:
  /// **'Aadhaar Number'**
  String get aadhaarNumber;

  /// No description provided for @pleaseEnter.
  ///
  /// In en, this message translates to:
  /// **'Please enter'**
  String get pleaseEnter;

  /// No description provided for @aadhaarConsent.
  ///
  /// In en, this message translates to:
  /// **'I hereby state that I have no objection in authenticating myself with Aadhaar Based Authentication System and I give consent to provide my Aadhaar number, OTP and biometric details for Aadhaar Based Authentication. I also give my explicit consent for accessing the mobile number and email address linked with my Aadhaar Number.'**
  String get aadhaarConsent;

  /// No description provided for @pleaseEnterAadhaarNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter Aadhaar Number'**
  String get pleaseEnterAadhaarNumber;

  /// No description provided for @pleaseProvideAadhaarConsent.
  ///
  /// In en, this message translates to:
  /// **'Please provide your consent for Aadhaar Based Authentication to proceed'**
  String get pleaseProvideAadhaarConsent;

  /// No description provided for @pleaseEnterValidAadhaar.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid Aadhaar Number'**
  String get pleaseEnterValidAadhaar;

  /// No description provided for @aadhaarVerificationCompleted.
  ///
  /// In en, this message translates to:
  /// **'Aadhaar verification completed'**
  String get aadhaarVerificationCompleted;

  /// No description provided for @faceRdAndroidOnly.
  ///
  /// In en, this message translates to:
  /// **'Face RD capture is only available on Android'**
  String get faceRdAndroidOnly;

  /// No description provided for @silo.
  ///
  /// In en, this message translates to:
  /// **'Silo'**
  String get silo;

  /// No description provided for @gazeReading.
  ///
  /// In en, this message translates to:
  /// **'Gaze Reading'**
  String get gazeReading;

  /// No description provided for @gazeReadingCode.
  ///
  /// In en, this message translates to:
  /// **'Gaze Reading Code'**
  String get gazeReadingCode;

  /// No description provided for @pleaseEnterGazeReading.
  ///
  /// In en, this message translates to:
  /// **'Please enter Gaze Reading'**
  String get pleaseEnterGazeReading;

  /// No description provided for @invalidGazeReading.
  ///
  /// In en, this message translates to:
  /// **'Invalid Gaze Reading'**
  String get invalidGazeReading;

  /// No description provided for @gaugeModeOn.
  ///
  /// In en, this message translates to:
  /// **'Gauge mode on'**
  String get gaugeModeOn;

  /// No description provided for @exportPdf.
  ///
  /// In en, this message translates to:
  /// **'Export PDF'**
  String get exportPdf;

  /// No description provided for @exportExcel.
  ///
  /// In en, this message translates to:
  /// **'Export Excel'**
  String get exportExcel;

  /// No description provided for @pdfFileName.
  ///
  /// In en, this message translates to:
  /// **'PDF File Name'**
  String get pdfFileName;

  /// No description provided for @excelFileName.
  ///
  /// In en, this message translates to:
  /// **'Excel File Name'**
  String get excelFileName;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @pdfCreatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'PDF created successfully'**
  String get pdfCreatedSuccessfully;

  /// No description provided for @excelCreatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Excel created successfully'**
  String get excelCreatedSuccessfully;

  /// No description provided for @issueWhileCreatingPdf.
  ///
  /// In en, this message translates to:
  /// **'Issue while creating PDF'**
  String get issueWhileCreatingPdf;

  /// No description provided for @issueWhileCreatingExcel.
  ///
  /// In en, this message translates to:
  /// **'Issue while creating Excel'**
  String get issueWhileCreatingExcel;

  /// No description provided for @srNo.
  ///
  /// In en, this message translates to:
  /// **'Sr No.'**
  String get srNo;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'hi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
