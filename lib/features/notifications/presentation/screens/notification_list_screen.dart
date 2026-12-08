import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routes/route_names.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_record_widgets.dart';
import '../providers/notification_providers.dart';

class NotificationListScreen extends ConsumerWidget {
  const NotificationListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(notificationListControllerProvider);
    final controller = ref.read(notificationListControllerProvider.notifier);
    final l10n = AppLocalizations.of(context);

    ref.listen<NotificationListState>(notificationListControllerProvider, (
      prev,
      next,
    ) {
      if (next.message != null && next.message != prev?.message) {
        context.showSnackBar(next.message!, isError: next.isError);
      }
    });

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        body: Column(
          children: [
            DbtScreenHeader(
              title: l10n.notifications,
              actions: [
                DbtHeaderAction(
                  icon: Icons.refresh,
                  tooltip: l10n.retry,
                  onPressed: state.isLoading ? null : controller.load,
                ),
              ],
            ),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: LoadingOverlay(
                  isLoading: state.isLoading,
                  child: CustomScrollView(
                    slivers: [
                      const SliverToBoxAdapter(child: DbtHeaderWave()),
                      if (state.items.isEmpty && !state.isLoading)
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: DbtEmptyState(message: l10n.noNotifications),
                        )
                      else if (state.items.isNotEmpty) ...[
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                            child: DbtCentered(
                              child: DbtSectionTitle(
                                title: l10n.records,
                                count: '${state.items.length}',
                              ),
                            ),
                          ),
                        ),
                        SliverPadding(
                          padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                          sliver: SliverList.separated(
                            itemCount: state.items.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 10),
                            itemBuilder: (context, index) {
                              final item = state.items[index];
                              final count =
                                  int.tryParse(
                                    item.attachmentCount?.trim() ?? '',
                                  ) ??
                                  0;
                              final doc = item.documentNo?.trim() ?? '';
                              return DbtCentered(
                                child: DbtRecordCard(
                                  icon: Icons.notifications_outlined,
                                  color: const Color(0xFF1E88E5),
                                  onTap: doc.isEmpty
                                      ? null
                                      : () {
                                          context.pushNamed(
                                            RouteNames.notificationDetail,
                                            queryParameters: {
                                              'documentNo': doc,
                                            },
                                          );
                                        },
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: DbtRecordTitle(
                                              item.subject ?? '—',
                                            ),
                                          ),
                                          if (count > 0) ...[
                                            const Icon(
                                              Icons.attach_file,
                                              size: 16,
                                            ),
                                            Text('$count'),
                                          ],
                                        ],
                                      ),
                                      if ((item.description ?? '')
                                          .isNotEmpty) ...[
                                        const SizedBox(height: 4),
                                        Text(
                                          item.description!,
                                          maxLines: 3,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                      if ((item.documentDate ?? '')
                                          .isNotEmpty) ...[
                                        const SizedBox(height: 6),
                                        DbtRecordDetail(
                                          icon: Icons.calendar_today_outlined,
                                          text: item.documentDate!,
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                      SliverPadding(
                        padding: EdgeInsets.only(
                          bottom: 20 + MediaQuery.paddingOf(context).bottom,
                        ),
                      ),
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
