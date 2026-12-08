import 'package:flutter/material.dart';
import '../../../../l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../providers/password_providers.dart';

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _userController = TextEditingController();
  final _otpController = TextEditingController();
  final _pinController = TextEditingController();
  final _confirmPinController = TextEditingController();
  bool _obscurePin = true;
  bool _obscureConfirm = true;

  @override
  void dispose() {
    _userController.dispose();
    _otpController.dispose();
    _pinController.dispose();
    _confirmPinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(forgotPasswordControllerProvider);
    final controller = ref.read(forgotPasswordControllerProvider.notifier);

    ref.listen<ForgotPasswordState>(forgotPasswordControllerProvider, (
      prev,
      next,
    ) {
      if (next.message != null && next.message != prev?.message) {
        context.showSnackBar(next.message!, isError: next.isError);
      }
      if (next.completed && !(prev?.completed ?? false)) {
        showDialog<void>(
          context: context,
          barrierDismissible: false,
          builder: (dialogContext) {
            final dialogL10n = AppLocalizations.of(dialogContext);
            return AlertDialog(
              title: Text(dialogL10n.success),
              content: Text(dialogL10n.passwordUpdated),
              actions: [
                FilledButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                    context.pop();
                  },
                  child: Text(dialogL10n.ok),
                ),
              ],
            );
          },
        );
      }
    });

    return Scaffold(
      appBar: AppBar(title: Text(l10n.forgotPassword)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            l10n.forgotPasswordHint,
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 20),
          AppTextField(
            controller: _userController,
            label: l10n.userId,
            prefixIcon: Icons.person_outline,
            enabled: !state.isBusy,
          ),
          const SizedBox(height: 16),
          if (!state.showOtpStep)
            AppButton(
              label: l10n.getOtp,
              isLoading: state.isBusy,
              onPressed: () => controller.requestOtp(_userController.text),
            ),
          if (state.showOtpStep) ...[
            AppTextField(
              controller: _otpController,
              label: l10n.otp,
              prefixIcon: Icons.sms_outlined,
              keyboardType: TextInputType.number,
              enabled: !state.isBusy,
            ),
            const SizedBox(height: 16),
            AppTextField(
              controller: _pinController,
              label: l10n.newPin,
              prefixIcon: Icons.lock_outline,
              obscureText: _obscurePin,
              enabled: !state.isBusy,
              suffixIcon: IconButton(
                onPressed: () => setState(() => _obscurePin = !_obscurePin),
                icon: Icon(
                  _obscurePin
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
            ),
            const SizedBox(height: 16),
            AppTextField(
              controller: _confirmPinController,
              label: l10n.confirmPin,
              prefixIcon: Icons.lock_person_outlined,
              obscureText: _obscureConfirm,
              enabled: !state.isBusy,
              suffixIcon: IconButton(
                onPressed: () =>
                    setState(() => _obscureConfirm = !_obscureConfirm),
                icon: Icon(
                  _obscureConfirm
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
            ),
            const SizedBox(height: 24),
            AppButton(
              label: l10n.setPin,
              isLoading: state.isBusy,
              onPressed: () => controller.submit(
                userId: _userController.text,
                otp: _otpController.text,
                pin: _pinController.text,
                confirmPin: _confirmPinController.text,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
