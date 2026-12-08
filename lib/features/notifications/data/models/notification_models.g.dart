// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NotificationListResponse _$NotificationListResponseFromJson(
  Map<String, dynamic> json,
) => _NotificationListResponse(
  items: (json['Loving'] as List<dynamic>?)
      ?.map((e) => NotificationListItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$NotificationListResponseToJson(
  _NotificationListResponse instance,
) => <String, dynamic>{'Loving': instance.items};

_NotificationListItem _$NotificationListItemFromJson(
  Map<String, dynamic> json,
) => _NotificationListItem(
  documentNo: const AsmxStringConverter().fromJson(json['Document_No']),
  subject: const AsmxStringConverter().fromJson(json['Subject']),
  description: const AsmxStringConverter().fromJson(json['Description']),
  documentDate: const AsmxStringConverter().fromJson(json['Document_Date']),
  attachmentCount: const AsmxStringConverter().fromJson(
    json['Attachment_Count'],
  ),
  result: const AsmxStringConverter().fromJson(json['Result']),
  responseCode: const AsmxStringConverter().fromJson(json['Response_Code']),
);

Map<String, dynamic> _$NotificationListItemToJson(
  _NotificationListItem instance,
) => <String, dynamic>{
  'Document_No': const AsmxStringConverter().toJson(instance.documentNo),
  'Subject': const AsmxStringConverter().toJson(instance.subject),
  'Description': const AsmxStringConverter().toJson(instance.description),
  'Document_Date': const AsmxStringConverter().toJson(instance.documentDate),
  'Attachment_Count': const AsmxStringConverter().toJson(
    instance.attachmentCount,
  ),
  'Result': const AsmxStringConverter().toJson(instance.result),
  'Response_Code': const AsmxStringConverter().toJson(instance.responseCode),
};

_NotificationDetailResponse _$NotificationDetailResponseFromJson(
  Map<String, dynamic> json,
) => _NotificationDetailResponse(
  items: (json['Loving'] as List<dynamic>?)
      ?.map((e) => NotificationDetailItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$NotificationDetailResponseToJson(
  _NotificationDetailResponse instance,
) => <String, dynamic>{'Loving': instance.items};

_NotificationDetailItem _$NotificationDetailItemFromJson(
  Map<String, dynamic> json,
) => _NotificationDetailItem(
  documentNo: const AsmxStringConverter().fromJson(json['Document_No']),
  subject: const AsmxStringConverter().fromJson(json['Subject']),
  description: const AsmxStringConverter().fromJson(json['Description']),
  documentDate: const AsmxStringConverter().fromJson(json['Document_Date']),
  attachmentCount: const AsmxStringConverter().fromJson(
    json['Attachment_Count'],
  ),
  result: const AsmxStringConverter().fromJson(json['Result']),
);

Map<String, dynamic> _$NotificationDetailItemToJson(
  _NotificationDetailItem instance,
) => <String, dynamic>{
  'Document_No': const AsmxStringConverter().toJson(instance.documentNo),
  'Subject': const AsmxStringConverter().toJson(instance.subject),
  'Description': const AsmxStringConverter().toJson(instance.description),
  'Document_Date': const AsmxStringConverter().toJson(instance.documentDate),
  'Attachment_Count': const AsmxStringConverter().toJson(
    instance.attachmentCount,
  ),
  'Result': const AsmxStringConverter().toJson(instance.result),
};

_NotificationAttachmentResponse _$NotificationAttachmentResponseFromJson(
  Map<String, dynamic> json,
) => _NotificationAttachmentResponse(
  items: (json['Loving'] as List<dynamic>?)
      ?.map(
        (e) => NotificationAttachmentItem.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
);

Map<String, dynamic> _$NotificationAttachmentResponseToJson(
  _NotificationAttachmentResponse instance,
) => <String, dynamic>{'Loving': instance.items};

_NotificationAttachmentItem _$NotificationAttachmentItemFromJson(
  Map<String, dynamic> json,
) => _NotificationAttachmentItem(
  fileName: const AsmxStringConverter().fromJson(json['FileName']),
  fileInfo: const AsmxStringConverter().fromJson(json['FILE_INFO']),
  result: const AsmxStringConverter().fromJson(json['Result']),
);

Map<String, dynamic> _$NotificationAttachmentItemToJson(
  _NotificationAttachmentItem instance,
) => <String, dynamic>{
  'FileName': const AsmxStringConverter().toJson(instance.fileName),
  'FILE_INFO': const AsmxStringConverter().toJson(instance.fileInfo),
  'Result': const AsmxStringConverter().toJson(instance.result),
};
