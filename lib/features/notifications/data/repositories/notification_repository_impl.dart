import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/base_repository.dart';
import '../../../../core/services/session_manager.dart';
import '../../domain/repositories/notification_repository.dart';
import '../datasources/notification_remote_datasource.dart';
import '../models/notification_models.dart';

class NotificationRepositoryImpl
    with BaseRepository
    implements NotificationRepository {
  NotificationRepositoryImpl(this._remote);

  final NotificationRemoteDataSource _remote;

  @override
  Future<List<NotificationListItem>> getList() {
    return safeApiCall(() async {
      final response = await _remote.getRegister();
      final items = response.items ?? const [];
      if (items.isEmpty) return const [];
      final code = items.first.responseCode;
      if (SessionManager.isSessionExpiredMessage(code)) {
        throw ServerException(message: code!);
      }
      return items
          .where((e) => (e.documentNo ?? '').trim().isNotEmpty)
          .toList(growable: false);
    });
  }

  @override
  Future<NotificationDetailItem> getDetail(String documentNo) {
    return safeApiCall(() async {
      final response = await _remote.getDetail(documentNo);
      final items = response.items ?? const [];
      if (items.isEmpty) {
        throw const ServerException(message: 'Notification not found');
      }
      return items.first;
    });
  }

  @override
  Future<List<NotificationAttachmentItem>> getAttachments(String documentNo) {
    return safeApiCall(() async {
      final response = await _remote.getAttachments(documentNo);
      return (response.items ?? const [])
          .where((e) => (e.fileInfo ?? '').trim().isNotEmpty)
          .toList(growable: false);
    });
  }

  @override
  Future<List<int>> downloadAttachment(String fileInfo) {
    return safeApiCall(() async {
      if (fileInfo.trim().isEmpty) {
        throw const ServerException(message: 'Attachment not available');
      }
      return _remote.downloadAttachment(fileInfo);
    });
  }
}
