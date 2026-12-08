import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_record_widgets.dart';
import '../providers/notification_providers.dart';

class NotificationDetailScreen extends ConsumerWidget {
  const NotificationDetailScreen({super.key, required this.documentNo});

  final String documentNo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(notificationDetailControllerProvider(documentNo));
    final controller = ref.read(
      notificationDetailControllerProvider(documentNo).notifier,
    );
    final detail = state.detail;
    final busy = state.isLoading || state.isBusy;

    ref.listen<NotificationDetailState>(
      notificationDetailControllerProvider(documentNo),
      (prev, next) {
        if (next.message != null && next.message != prev?.message) {
          context.showSnackBar(next.message!, isError: next.isError);
        }
      },
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        body: Column(
          children: [
            DbtScreenHeader(title: l10n.notification),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: LoadingOverlay(
                  isLoading: busy,
                  child: detail == null
                      ? busy
                            ? const SizedBox.expand()
                            : DbtEmptyState(message: l10n.notificationNotFound)
                      : ListView(
                          padding: EdgeInsets.fromLTRB(
                            16,
                            4,
                            16,
                            20 + MediaQuery.paddingOf(context).bottom,
                          ),
                          children: [
                            Stack(
                              children: [
                                const Positioned(
                                  top: 0,
                                  left: 0,
                                  right: 0,
                                  child: DbtHeaderWave(),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 4),
                                  child: DbtCentered(
                                    child: DbtCard(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          DbtRecordTitle(detail.subject ?? '—'),
                                          if ((detail.documentDate ?? '')
                                              .isNotEmpty) ...[
                                            const SizedBox(height: 4),
                                            DbtRecordDetail(
                                              icon:
                                                  Icons.calendar_today_outlined,
                                              text: detail.documentDate!,
                                            ),
                                          ],
                                          if ((detail.description ?? '')
                                              .isNotEmpty) ...[
                                            const SizedBox(height: 12),
                                            Text(detail.description!),
                                          ],
                                          const SizedBox(height: 8),
                                          Text(
                                            'Attachments: ${detail.attachmentCount ?? '0'}',
                                            style: Theme.of(
                                              context,
                                            ).textTheme.labelLarge,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            if (state.attachments.isNotEmpty) ...[
                              const SizedBox(height: 14),
                              DbtCentered(
                                child: DbtSectionTitle(
                                  title: l10n.attachment,
                                  count: '${state.attachments.length}',
                                ),
                              ),
                              const SizedBox(height: 10),
                              ...state.attachments.map(
                                (attachment) => Padding(
                                  padding: const EdgeInsets.only(bottom: 10),
                                  child: DbtCentered(
                                    child: DbtRecordCard(
                                      icon: Icons.insert_drive_file_outlined,
                                      color: const Color(0xFF1E88E5),
                                      onTap: () => controller.downloadAndShare(
                                        attachment,
                                      ),
                                      child: DbtRecordTitle(
                                        attachment.fileName ?? l10n.attachment,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
