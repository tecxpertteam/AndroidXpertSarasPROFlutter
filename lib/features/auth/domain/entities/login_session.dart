import 'package:equatable/equatable.dart';

import '../../../../core/constants/app_constants.dart';

class LoginSession extends Equatable {
  const LoginSession({
    required this.userAppType,
    required this.currentUserName,
    required this.currentUserCode,
    required this.mccName,
    required this.mccCode,
  });

  final String userAppType;
  final String currentUserName;
  final String currentUserCode;
  final String mccName;
  final String mccCode;

  @override
  List<Object?> get props => [
    userAppType,
    currentUserName,
    currentUserCode,
    mccName,
    mccCode,
  ];
}

enum PostLoginDestination { dashboard, rpList, zoneReport, unsupported }

/// Shared splash / login routing for user app types V/A/M/F/B/R/Z.
PostLoginDestination postLoginDestinationFor(String userAppType) {
  if (AppConstants.dashboardUserTypes.contains(userAppType)) {
    return PostLoginDestination.dashboard;
  }
  if (userAppType == AppConstants.rpUserType) {
    return PostLoginDestination.rpList;
  }
  if (userAppType == AppConstants.zoneUserType) {
    return PostLoginDestination.zoneReport;
  }
  return PostLoginDestination.unsupported;
}
