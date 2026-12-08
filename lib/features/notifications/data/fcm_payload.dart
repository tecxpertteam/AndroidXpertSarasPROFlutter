import 'package:firebase_messaging/firebase_messaging.dart';

/// Title/body extraction matching native `FirebaseMessagingService`.
class FcmPayload {
  const FcmPayload({required this.title, required this.body, this.imageUrl});

  final String title;
  final String body;
  final String? imageUrl;

  factory FcmPayload.fromRemoteMessage(RemoteMessage message) {
    return FcmPayload.fromMaps(
      data: message.data,
      notificationTitle: message.notification?.title,
      notificationBody: message.notification?.body,
    );
  }

  /// Pure parser for unit tests (no Firebase init required).
  factory FcmPayload.fromMaps({
    Map<String, dynamic>? data,
    String? notificationTitle,
    String? notificationBody,
  }) {
    final map = data ?? const <String, dynamic>{};
    final image = map['image']?.toString();
    if (image != null && image.trim().isNotEmpty) {
      return FcmPayload(
        title: notificationTitle?.trim().isNotEmpty == true
            ? notificationTitle!.trim()
            : (map['title']?.toString() ?? 'Saras Procurement'),
        body: notificationBody?.trim().isNotEmpty == true
            ? notificationBody!.trim()
            : (map['msg']?.toString() ?? map['message']?.toString() ?? ''),
        imageUrl: image.trim(),
      );
    }

    final title =
        (map['title']?.toString() ?? notificationTitle ?? 'Saras Procurement')
            .trim();
    final body =
        (map['msg']?.toString() ??
                map['message']?.toString() ??
                notificationBody ??
                '')
            .trim();
    return FcmPayload(title: title, body: body);
  }
}
