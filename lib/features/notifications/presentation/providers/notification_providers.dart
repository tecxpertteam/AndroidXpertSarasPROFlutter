import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../data/datasources/notification_remote_datasource.dart';
import '../../data/models/notification_models.dart';
import '../../data/repositories/notification_repository_impl.dart';
import '../../domain/repositories/notification_repository.dart';
import '../utils/notification_attachment_sharer.dart';

final notificationRemoteDataSourceProvider =
    Provider<NotificationRemoteDataSource>((ref) {
      return NotificationRemoteDataSourceImpl(
        client: ref.watch(dioClientProvider),
        prefs: ref.watch(prefsServiceProvider),
      );
    });

final notificationRepositoryProvider = Provider<NotificationRepository>((ref) {
  return NotificationRepositoryImpl(
    ref.watch(notificationRemoteDataSourceProvider),
  );
});

/// Dashboard marquee — first notification description (soft-fail).
final notificationMarqueeProvider = FutureProvider.autoDispose<String?>((
  ref,
) async {
  try {
    final items = await ref.watch(notificationRepositoryProvider).getList();
    if (items.isEmpty) return null;
    final desc = items.first.description?.trim();
    return (desc == null || desc.isEmpty) ? null : desc;
  } catch (_) {
    return null;
  }
});

class NotificationListState {
  const NotificationListState({
    this.isLoading = true,
    this.items = const [],
    this.message,
    this.isError = false,
  });

  final bool isLoading;
  final List<NotificationListItem> items;
  final String? message;
  final bool isError;

  NotificationListState copyWith({
    bool? isLoading,
    List<NotificationListItem>? items,
    String? message,
    bool? isError,
    bool clearMessage = false,
  }) {
    return NotificationListState(
      isLoading: isLoading ?? this.isLoading,
      items: items ?? this.items,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
    );
  }
}

final notificationListControllerProvider =
    StateNotifierProvider.autoDispose<
      NotificationListController,
      NotificationListState
    >((ref) {
      return NotificationListController(ref);
    });

class NotificationListController extends StateNotifier<NotificationListState> {
  NotificationListController(this._ref) : super(const NotificationListState()) {
    load();
  }

  final Ref _ref;

  NotificationRepository get _repo => _ref.read(notificationRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearMessage: true);
    try {
      final items = await _repo.getList();
      state = state.copyWith(isLoading: false, items: items);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isLoading: false,
        items: const [],
        message: failure.message,
        isError: true,
      );
    }
  }
}

class NotificationDetailState {
  const NotificationDetailState({
    this.isLoading = true,
    this.isBusy = false,
    this.detail,
    this.attachments = const [],
    this.message,
    this.isError = false,
  });

  final bool isLoading;
  final bool isBusy;
  final NotificationDetailItem? detail;
  final List<NotificationAttachmentItem> attachments;
  final String? message;
  final bool isError;

  NotificationDetailState copyWith({
    bool? isLoading,
    bool? isBusy,
    NotificationDetailItem? detail,
    List<NotificationAttachmentItem>? attachments,
    String? message,
    bool? isError,
    bool clearMessage = false,
  }) {
    return NotificationDetailState(
      isLoading: isLoading ?? this.isLoading,
      isBusy: isBusy ?? this.isBusy,
      detail: detail ?? this.detail,
      attachments: attachments ?? this.attachments,
      message: clearMessage ? null : (message ?? this.message),
      isError: isError ?? this.isError,
    );
  }
}

final notificationDetailControllerProvider = StateNotifierProvider.autoDispose
    .family<NotificationDetailController, NotificationDetailState, String>((
      ref,
      documentNo,
    ) {
      return NotificationDetailController(ref, documentNo);
    });

class NotificationDetailController
    extends StateNotifier<NotificationDetailState> {
  NotificationDetailController(this._ref, this.documentNo)
    : super(const NotificationDetailState()) {
    load();
  }

  final Ref _ref;
  final String documentNo;

  NotificationRepository get _repo => _ref.read(notificationRepositoryProvider);

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearMessage: true);
    try {
      final detail = await _repo.getDetail(documentNo);
      var attachments = const <NotificationAttachmentItem>[];
      final count = int.tryParse(detail.attachmentCount?.trim() ?? '') ?? 0;
      if (count > 0) {
        try {
          attachments = await _repo.getAttachments(documentNo);
        } catch (_) {
          attachments = const [];
        }
      }
      state = state.copyWith(
        isLoading: false,
        detail: detail,
        attachments: attachments,
      );
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isLoading: false,
        message: failure.message,
        isError: true,
      );
    }
  }

  Future<void> downloadAndShare(NotificationAttachmentItem item) async {
    final info = item.fileInfo?.trim() ?? '';
    if (info.isEmpty) {
      state = state.copyWith(
        message: 'Attachment not available',
        isError: true,
      );
      return;
    }
    state = state.copyWith(isBusy: true, clearMessage: true);
    try {
      final bytes = await _repo.downloadAttachment(info);
      await NotificationAttachmentSharer.share(
        bytes: bytes,
        fileName: item.fileName ?? 'attachment',
      );
      state = state.copyWith(isBusy: false);
    } catch (e) {
      final failure = e is Failure ? e : ErrorHandler.mapExceptionToFailure(e);
      state = state.copyWith(
        isBusy: false,
        message: failure.message,
        isError: true,
      );
    }
  }
}
