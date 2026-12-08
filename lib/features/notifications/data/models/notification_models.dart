import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'notification_models.freezed.dart';
part 'notification_models.g.dart';

@freezed
abstract class NotificationListResponse with _$NotificationListResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory NotificationListResponse({
    @JsonKey(name: 'Loving') List<NotificationListItem>? items,
  }) = _NotificationListResponse;

  factory NotificationListResponse.fromJson(Map<String, dynamic> json) =>
      _$NotificationListResponseFromJson(json);
}

@freezed
abstract class NotificationListItem with _$NotificationListItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory NotificationListItem({
    @JsonKey(name: 'Document_No') String? documentNo,
    @JsonKey(name: 'Subject') String? subject,
    @JsonKey(name: 'Description') String? description,
    @JsonKey(name: 'Document_Date') String? documentDate,
    @JsonKey(name: 'Attachment_Count') String? attachmentCount,
    @JsonKey(name: 'Result') String? result,
    @JsonKey(name: 'Response_Code') String? responseCode,
  }) = _NotificationListItem;

  factory NotificationListItem.fromJson(Map<String, dynamic> json) =>
      _$NotificationListItemFromJson(json);
}

@freezed
abstract class NotificationDetailResponse with _$NotificationDetailResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory NotificationDetailResponse({
    @JsonKey(name: 'Loving') List<NotificationDetailItem>? items,
  }) = _NotificationDetailResponse;

  factory NotificationDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$NotificationDetailResponseFromJson(json);
}

@freezed
abstract class NotificationDetailItem with _$NotificationDetailItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory NotificationDetailItem({
    @JsonKey(name: 'Document_No') String? documentNo,
    @JsonKey(name: 'Subject') String? subject,
    @JsonKey(name: 'Description') String? description,
    @JsonKey(name: 'Document_Date') String? documentDate,
    @JsonKey(name: 'Attachment_Count') String? attachmentCount,
    @JsonKey(name: 'Result') String? result,
  }) = _NotificationDetailItem;

  factory NotificationDetailItem.fromJson(Map<String, dynamic> json) =>
      _$NotificationDetailItemFromJson(json);
}

@freezed
abstract class NotificationAttachmentResponse
    with _$NotificationAttachmentResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory NotificationAttachmentResponse({
    @JsonKey(name: 'Loving') List<NotificationAttachmentItem>? items,
  }) = _NotificationAttachmentResponse;

  factory NotificationAttachmentResponse.fromJson(Map<String, dynamic> json) =>
      _$NotificationAttachmentResponseFromJson(json);
}

@freezed
abstract class NotificationAttachmentItem with _$NotificationAttachmentItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory NotificationAttachmentItem({
    @JsonKey(name: 'FileName') String? fileName,
    @JsonKey(name: 'FILE_INFO') String? fileInfo,
    @JsonKey(name: 'Result') String? result,
  }) = _NotificationAttachmentItem;

  factory NotificationAttachmentItem.fromJson(Map<String, dynamic> json) =>
      _$NotificationAttachmentItemFromJson(json);
}
