import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../providers/verify_aadhaar_providers.dart';

/// Native `AadhaarVerificationActivity` — Face RD capture + Sewadwaar auth.
class VerifyAadhaarScreen extends ConsumerWidget {
  const VerifyAadhaarScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(verifyAadhaarControllerProvider);
    final controller = ref.read(verifyAadhaarControllerProvider.notifier);

    ref.listen<VerifyAadhaarState>(verifyAadhaarControllerProvider, (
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
            DbtScreenHeader(title: l10n.menuVerifyAadhaar),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: LoadingOverlay(
                  isLoading: state.isBusy,
                  child: ListView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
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
                              child: DbtSectionCard(
                                icon: Icons.fingerprint,
                                color: const Color(0xFF1E88E5),
                                title: l10n.aadhaarNumber,
                                child: Column(
                                  children: [
                                    _AadhaarField(
                                      initialValue: state.aadhaar,
                                      hint: l10n.pleaseEnter,
                                      label: l10n.aadhaarNumber,
                                      onChanged: controller.setAadhaar,
                                    ),
                                    CheckboxListTile(
                                      contentPadding: EdgeInsets.zero,
                                      value: state.consent,
                                      onChanged: state.isBusy
                                          ? null
                                          : (v) => controller.setConsent(
                                              v ?? false,
                                            ),
                                      controlAffinity:
                                          ListTileControlAffinity.leading,
                                      title: Text(l10n.aadhaarConsent),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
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
            label: l10n.submit,
            icon: Icons.fingerprint,
            onPressed: state.isBusy ? null : controller.submit,
          ),
        ),
      ),
    );
  }
}

class _AadhaarField extends StatefulWidget {
  const _AadhaarField({
    required this.initialValue,
    required this.hint,
    required this.label,
    required this.onChanged,
  });

  final String initialValue;
  final String hint;
  final String label;
  final ValueChanged<String> onChanged;

  @override
  State<_AadhaarField> createState() => _AadhaarFieldState();
}

class _AadhaarFieldState extends State<_AadhaarField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DbtTextInput(
      controller: _controller,
      label: widget.label,
      keyboardType: TextInputType.number,
      maxLength: 12,
      hintText: widget.hint,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      onChanged: widget.onChanged,
    );
  }
}
