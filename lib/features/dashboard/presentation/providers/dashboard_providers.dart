import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../data/datasources/dashboard_remote_datasource.dart';
import '../../data/models/banner_models.dart';
import '../../data/repositories/dashboard_repository_impl.dart';
import '../../domain/dashboard_menu_visibility.dart';
import '../../domain/entities/dashboard_menu_item.dart';
import '../../domain/repositories/dashboard_repository.dart';

final dashboardRemoteDataSourceProvider = Provider<DashboardRemoteDataSource>((
  ref,
) {
  return DashboardRemoteDataSourceImpl(
    client: ref.watch(dioClientProvider),
    prefs: ref.watch(prefsServiceProvider),
  );
});

final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  return DashboardRepositoryImpl(
    remote: ref.watch(dashboardRemoteDataSourceProvider),
    prefs: ref.watch(prefsServiceProvider),
    cache: ref.watch(jsonCacheStoreProvider),
  );
});

final dashboardSettingsProvider = FutureProvider.autoDispose<void>((ref) async {
  await ref.watch(dashboardRepositoryProvider).loadDashboardSettings();
});

final dashboardMenuVisibilityProvider = Provider<DashboardMenuVisibility>((
  ref,
) {
  // Rebuild menus when settings finish loading.
  ref.watch(dashboardSettingsProvider);
  return DashboardMenuVisibility(ref.watch(prefsServiceProvider));
});

final dashboardSelectedTabProvider = StateProvider<DashboardTab>(
  (ref) => DashboardTab.entry,
);

final dashboardVisibleTabsProvider = Provider<List<DashboardTab>>((ref) {
  return ref.watch(dashboardMenuVisibilityProvider).visibleTabs();
});

final dashboardMenuItemsProvider = Provider<List<DashboardMenuItem>>((ref) {
  final visibility = ref.watch(dashboardMenuVisibilityProvider);
  final tabs = visibility.visibleTabs();
  var selected = ref.watch(dashboardSelectedTabProvider);
  if (!tabs.contains(selected)) {
    selected = tabs.first;
  }
  return visibility.itemsFor(selected);
});

final dashboardHeaderProvider = Provider<String?>((ref) {
  ref.watch(dashboardSettingsProvider);
  return ref.watch(dashboardMenuVisibilityProvider).headerSubtitle();
});

/// Type V only — ledger summary cards for the dashboard carousel.
final dashboardBannerProvider =
    FutureProvider.autoDispose<List<LedgerDashboardItem>>((ref) async {
      ref.watch(dashboardSettingsProvider);
      final type = ref
          .watch(prefsServiceProvider)
          .userAppType
          .trim()
          .toUpperCase();
      if (type != 'V') return const [];
      return ref.watch(dashboardRepositoryProvider).getLedgerDashboard();
    });
