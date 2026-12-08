import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../providers/cattle_providers.dart';

class CattleDetailScreen extends ConsumerStatefulWidget {
  const CattleDetailScreen({super.key});

  @override
  ConsumerState<CattleDetailScreen> createState() => _CattleDetailScreenState();
}

class _CattleDetailScreenState extends ConsumerState<CattleDetailScreen> {
  final _milch = TextEditingController();
  final _counts = List.generate(4, (_) => TextEditingController());
  final _breeds = List.generate(4, (_) => TextEditingController());

  @override
  void dispose() {
    _milch.dispose();
    for (final c in _counts) {
      c.dispose();
    }
    for (final b in _breeds) {
      b.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(cattleFormControllerProvider);
    final controller = ref.read(cattleFormControllerProvider.notifier);
    final prefs = ref.watch(prefsServiceProvider);

    ref.listen<CattleFormState>(cattleFormControllerProvider, (prev, next) {
      if (next.message != null && next.message != prev?.message) {
        context.showSnackBar(next.message!, isError: next.isError);
      }
      if (next.saved && next.saved != prev?.saved) {
        context.pop();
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
              title: l10n.menuCattleDetails,
              subtitle: 'MP [${prefs.mpCode}]',
            ),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: LoadingOverlay(
                  isLoading: state.isBusy,
                  child: ListView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    padding: const EdgeInsets.only(bottom: 20),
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
                            padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
                            child: DbtCentered(
                              child: DbtCard(
                                child: DbtTextInput(
                                  controller: _milch,
                                  label: l10n.milchAnimalCount,
                                  keyboardType: TextInputType.number,
                                  onChanged: controller.setMilchCount,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      for (var i = 0; i < state.animals.length; i++)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                          child: DbtCentered(
                            child: _AnimalCard(
                              animal: state.animals[i],
                              countController: _counts[i],
                              breedController: _breeds[i],
                              l10n: l10n,
                              onCount: (v) =>
                                  controller.updateAnimal(i, count: v),
                              onBreed: (v) =>
                                  controller.updateAnimal(i, breed: v),
                              onStatus: (v) =>
                                  controller.updateAnimal(i, status: v),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: DbtActionBar(
          child: DbtPrimaryButton(
            label: l10n.save,
            icon: Icons.save_outlined,
            onPressed: state.isBusy ? null : controller.save,
          ),
        ),
      ),
    );
  }
}

class _AnimalCard extends StatelessWidget {
  const _AnimalCard({
    required this.animal,
    required this.countController,
    required this.breedController,
    required this.l10n,
    required this.onCount,
    required this.onBreed,
    required this.onStatus,
  });

  final CattleAnimalRow animal;
  final TextEditingController countController;
  final TextEditingController breedController;
  final AppLocalizations l10n;
  final ValueChanged<String> onCount;
  final ValueChanged<String> onBreed;
  final ValueChanged<String> onStatus;

  @override
  Widget build(BuildContext context) {
    final style = _styleFor(animal.type);
    return DbtSectionCard(
      icon: style.icon,
      color: style.color,
      title: animal.type,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: DbtTextInput(
                  controller: countController,
                  label: l10n.count,
                  keyboardType: TextInputType.number,
                  onChanged: onCount,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: DbtTextInput(
                  controller: breedController,
                  label: l10n.breed,
                  onChanged: onBreed,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          DbtFieldLabel(l10n.status),
          DbtSegmentedChoice(
            selected: animal.status,
            onSelected: onStatus,
            options: [
              for (final status in cattleStatuses)
                DbtChoice(value: status, label: status),
            ],
          ),
        ],
      ),
    );
  }
}

({IconData icon, Color color}) _styleFor(String type) {
  return switch (type) {
    'Buffalo' => (icon: Icons.water_outlined, color: const Color(0xFF5C6BC0)),
    'Camel' => (icon: Icons.wb_sunny_outlined, color: const Color(0xFFF57C00)),
    'Goat' => (icon: Icons.grass_outlined, color: const Color(0xFF43A047)),
    _ => (icon: Icons.pets_outlined, color: const Color(0xFF8D6E63)),
  };
}
