import '../../l10n/app_localizations.dart';

/// Maps known English client/API wrapper strings to localized text.
/// Dynamic server messages and interpolated validation strings pass through.
String localizeAppMessage(String message, AppLocalizations l10n) {
  switch (message.trim()) {
    case 'No internet connection':
    case 'Check your internet connection':
      return l10n.noInternet;
    case 'Please select union':
      return l10n.pleaseSelectUnion;
    case 'Please enter user ID':
      return l10n.pleaseEnterUserId;
    case 'Please enter password':
      return l10n.pleaseEnterPassword;
    case 'Please enter OTP':
      return l10n.pleaseEnterOtp;
    case 'Please enter PIN':
      return l10n.pleaseEnterPin;
    case 'Please confirm PIN':
      return l10n.pleaseConfirmPin;
    case 'Please enter old password':
      return l10n.pleaseEnterOldPassword;
    case 'Please enter new password':
      return l10n.pleaseEnterNewPassword;
    case 'Please confirm new password':
      return l10n.pleaseConfirmNewPassword;
    case 'PIN mismatch':
      return l10n.pinsDoNotMatch;
    case 'Password mismatch':
      return l10n.passwordsDoNotMatch;
    case 'Unauthorized user type':
      return l10n.unauthorizedUserType;
    case 'Invalid login credentials':
      return l10n.invalidLoginCredentials;
    case 'Unable to load unions':
      return l10n.unableToLoadUnions;
    case 'Failed to load unions':
      return l10n.failedLoadUnions;
    case 'Please select from date':
      return l10n.pleaseSelectFromDate;
    case 'Please select to date':
      return l10n.pleaseSelectToDate;
    case 'Please select from and to date':
      return l10n.pleaseSelectFromAndToDate;
    case 'Please select date':
      return l10n.pleaseSelectDate;
    case 'Please select route':
      return l10n.pleaseSelectRoute;
    case 'Please select report type':
      return l10n.pleaseSelectReportType;
    case 'Select From Date first':
      return l10n.selectFromDateFirst;
    case 'Not allowed to update date':
      return l10n.notAllowedToUpdateDate;
    case 'Bill file not available':
      return l10n.billFileNotAvailable;
    case 'No routes found':
      return l10n.noRoutesFound;
    case 'No data found':
      return l10n.noDataFound;
    case 'No record found':
      return l10n.noRecordFound;
    case 'Loading farmers...':
      return l10n.loadingFarmers;
    case 'Loading VLC list...':
      return l10n.loadingVlcList;
    case 'Customer care not available':
      return l10n.customerCareNotAvailable;
    case 'VLC code not available':
      return l10n.vlcCodeNotAvailable;
    case 'Attachment not available':
      return l10n.attachmentNotAvailable;
    case 'Notification not found':
      return l10n.notificationNotFound;
    case 'Unable to load DCS profile':
      return l10n.unableToLoadDcsProfile;
    case 'Please enable location services':
      return l10n.pleaseEnableLocation;
    case 'Location permission required':
      return l10n.locationPermissionRequired;
    case 'Unable to generate OTP':
      return l10n.unableToGenerateOtp;
    case 'Unable to reset password':
      return l10n.unableToResetPassword;
    case 'Please select farmer':
      return l10n.pleaseSelectFarmer;
    case 'Please fill quantity':
      return l10n.pleaseFillQuantity;
    case 'Please select MP code':
      return l10n.pleaseSelectMpCode;
    case 'PROFILE_PHOTO_UPDATED':
      return l10n.profilePhotoUpdated;
    case 'No VLC found':
      return l10n.noVlcFound;
    case 'No cattle records found':
      return l10n.noCattleFound;
    case 'No DCS found':
      return l10n.noDcsFound;
    case 'No profile data found':
      return l10n.noProfileData;
    case 'Only today\'s date is allowed':
      return l10n.onlyTodayDate;
    case 'Please enter farmer count':
      return l10n.pleaseEnterFarmerCount;
    case 'Session expired. Please login again.':
      return l10n.sessionExpired;
    case 'Success':
      return l10n.success;
    case 'Password updated':
      return l10n.passwordUpdated;
    case 'No farmers found':
      return l10n.noFarmersFound;
    case 'No summary records':
      return l10n.noSummaryRecords;
    case 'No Status found':
      return l10n.noStatusFound;
    case 'Please confirm approval.':
      return l10n.pleaseConfirmApproval;
    case 'Do you want to approve DBT for this cycle?':
      return l10n.approveDbtConfirm;
    case 'Select from date to load register':
      return l10n.selectFromDateToLoadRegister;
    case 'Select from date to load report':
      return l10n.selectFromDateToLoadReport;
    case 'Select from date to load farmers':
      return l10n.selectFromDateToLoadFarmers;
    case 'AMCU_DETAILS_UPDATED':
    case 'AMCU details updated successfully':
      return l10n.amcuDetailsUpdated;
    case 'Please select Milk Analyzer availability':
      return l10n.pleaseSelectMilkAnalyzerAvailability;
    case 'Please select Weighing Machine availability':
      return l10n.pleaseSelectWeighingAvailability;
    case 'Select Milk Analyzer brand':
      return l10n.selectMilkAnalyzerBrand;
    case 'Enter Milk Analyzer serial number':
      return l10n.enterMilkAnalyzerSerial;
    case 'Upload Milk Analyzer image':
      return l10n.uploadMilkAnalyzerImage;
    case 'Select Weighing Machine brand':
      return l10n.selectWeighingBrand;
    case 'Enter Weighing serial number':
      return l10n.enterWeighingSerial;
    case 'Upload Weighing Machine image':
      return l10n.uploadWeighingImage;
    case 'BMC collection saved':
      return l10n.bmcCollectionSaved;
    case 'BMC collection posted':
      return l10n.bmcCollectionPosted;
    case 'Collection already posted':
      return l10n.collectionAlreadyPosted;
    case 'Please add at least one complete trip':
      return l10n.pleaseAddCompleteTrip;
    case 'Unable to post — missing PK ID':
      return l10n.unableToPostMissingPk;
    case 'Please enter Aadhaar Number':
      return l10n.pleaseEnterAadhaarNumber;
    case 'Please provide your consent for Aadhaar Based Authentication to proceed':
      return l10n.pleaseProvideAadhaarConsent;
    case 'Please enter a valid Aadhaar Number':
      return l10n.pleaseEnterValidAadhaar;
    case 'Aadhaar verification completed':
      return l10n.aadhaarVerificationCompleted;
    case 'Face RD capture is only available on Android':
      return l10n.faceRdAndroidOnly;
    case 'Please enter Gaze Reading':
      return l10n.pleaseEnterGazeReading;
    case 'Invalid Gaze Reading':
      return l10n.invalidGazeReading;
    case 'PDF created successfully':
      return l10n.pdfCreatedSuccessfully;
    case 'Issue while creating PDF':
      return l10n.issueWhileCreatingPdf;
    case 'Shift time is over. Please restart collection.':
      return l10n.shiftTimeOver;
    default:
      return message;
  }
}
