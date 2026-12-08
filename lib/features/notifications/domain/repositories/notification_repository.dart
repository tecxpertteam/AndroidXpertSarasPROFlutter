import '../../data/models/notification_models.dart';

abstract class NotificationRepository {
  Future<List<NotificationListItem>> getList();

  Future<NotificationDetailItem> getDetail(String documentNo);

  Future<List<NotificationAttachmentItem>> getAttachments(String documentNo);

  Future<List<int>> downloadAttachment(String fileInfo);
}
