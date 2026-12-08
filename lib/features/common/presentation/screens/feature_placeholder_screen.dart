import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../dashboard/domain/dashboard_menu_catalog.dart';
import '../../../dashboard/domain/entities/dashboard_menu_item.dart';

/// Temporary destination until each native module is ported.
class FeaturePlaceholderScreen extends StatelessWidget {
  const FeaturePlaceholderScreen({super.key, required this.moduleId});

  final String moduleId;

  DashboardMenuItem? get _item {
    final all = [
      ...DashboardMenuCatalog.entry,
      ...DashboardMenuCatalog.report,
      ...DashboardMenuCatalog.masters,
    ];
    for (final item in all) {
      if (item.routeId == moduleId) return item;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final item = _item;
    final title = item?.title ?? moduleId;

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                item?.icon ?? Icons.construction_outlined,
                size: 64,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 16),
              Text(
                title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'This module matches the native menu and will be ported next '
                'with the same business logic.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: () => context.pop(),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Back to Dashboard'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
