class OtpGenerateResponse {
  OtpGenerateResponse({this.items});

  final List<OtpMessageItem>? items;

  factory OtpGenerateResponse.fromJson(Map<String, dynamic> json) {
    final raw = json['ForgetPasswordOTPGenerate'];
    return OtpGenerateResponse(
      items: raw is List
          ? raw
                .whereType<Map<String, dynamic>>()
                .map(OtpMessageItem.fromJson)
                .toList()
          : null,
    );
  }
}

class OtpResetResponse {
  OtpResetResponse({this.items});

  final List<OtpMessageItem>? items;

  factory OtpResetResponse.fromJson(Map<String, dynamic> json) {
    final raw = json['ForgetPasswordResetPwd'];
    return OtpResetResponse(
      items: raw is List
          ? raw
                .whereType<Map<String, dynamic>>()
                .map(OtpMessageItem.fromJson)
                .toList()
          : null,
    );
  }
}

class ResetPasswordResponse {
  ResetPasswordResponse({this.items});

  final List<OtpMessageItem>? items;

  factory ResetPasswordResponse.fromJson(Map<String, dynamic> json) {
    final raw = json['Loving'];
    return ResetPasswordResponse(
      items: raw is List
          ? raw
                .whereType<Map<String, dynamic>>()
                .map(OtpMessageItem.fromJson)
                .toList()
          : null,
    );
  }
}

class OtpMessageItem {
  OtpMessageItem({this.responseReset, this.result});

  final String? responseReset;
  final String? result;

  factory OtpMessageItem.fromJson(Map<String, dynamic> json) {
    return OtpMessageItem(
      responseReset: json['Response_Reset']?.toString(),
      result: json['Result']?.toString(),
    );
  }

  bool get isSuccess => result?.toLowerCase() == 'true';
}
