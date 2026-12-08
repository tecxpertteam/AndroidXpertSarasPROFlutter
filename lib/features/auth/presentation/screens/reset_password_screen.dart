import 'package:flutter/material.dart';
import '../../../../l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../providers/password_providers.dart';

class ResetPasswordScreen extends ConsumerStatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  ConsumerState<ResetPasswordScreen> createState() =>
      _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends ConsumerState<ResetPasswordScreen> {
  final _userController = TextEditingController();
  final _oldController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _obscureOld = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;

  @override
  void dispose() {
    _userController.dispose();
    _oldController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(resetPasswordControllerProvider);
    final controller = ref.read(resetPasswordControllerProvider.notifier);

    ref.listen<ResetPasswordState>(resetPasswordControllerProvider, (
      prev,
      next,
    ) {
      if (next.message != null && next.message != prev?.message) {
        context.showSnackBar(next.message!, isError: next.isError);
      }
      if (next.completed && !(prev?.completed ?? false)) {
        context.pop();
      }
    });

    return Scaffold(
      appBar: AppBar(title: Text(l10n.resetPassword)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            l10n.resetPasswordHint,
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
          AppTextField(
            controller: _oldController,
            label: l10n.oldPassword,
            prefixIcon: Icons.lock_outline,
            obscureText: _obscureOld,
            enabled: !state.isBusy,
            suffixIcon: IconButton(
              onPressed: () => setState(() => _obscureOld = !_obscureOld),
              icon: Icon(
                _obscureOld
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
              ),
            ),
          ),
          const SizedBox(height: 16),
          AppTextField(
            controller: _newController,
            label: l10n.newPassword,
            prefixIcon: Icons.lock_reset_outlined,
            obscureText: _obscureNew,
            enabled: !state.isBusy,
            suffixIcon: IconButton(
              onPressed: () => setState(() => _obscureNew = !_obscureNew),
              icon: Icon(
                _obscureNew
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
              ),
            ),
          ),
          const SizedBox(height: 16),
          AppTextField(
            controller: _confirmController,
            label: l10n.confirmNewPassword,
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
            label: l10n.resetPassword,
            isLoading: state.isBusy,
            onPressed: () => controller.submit(
              userId: _userController.text,
              oldPassword: _oldController.text,
              newPassword: _newController.text,
              confirmPassword: _confirmController.text,
            ),
          ),
        ],
      ),
    );
  }
}
