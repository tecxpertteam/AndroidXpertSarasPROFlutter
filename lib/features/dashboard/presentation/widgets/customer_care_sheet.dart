import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../l10n/app_localizations.dart';
import '../../data/models/customer_care_models.dart';

Future<void> showCustomerCareSheet(
  BuildContext context, {
  required CustomerCareItem contact,
}) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (context) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Customer Care',
                style: Theme.of(context).textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              _CallerRow(
                name: contact.person1?.trim().isNotEmpty == true
                    ? contact.person1!
                    : 'Caller 1',
                number: contact.number1,
              ),
              const SizedBox(height: 12),
              _CallerRow(
                name: contact.person2?.trim().isNotEmpty == true
                    ? contact.person2!
                    : 'Caller 2',
                number: contact.number2,
              ),
            ],
          ),
        ),
      );
    },
  );
}

class _CallerRow extends StatelessWidget {
  const _CallerRow({required this.name, required this.number});

  final String name;
  final String? number;

  Future<void> _dial(BuildContext context) async {
    final phone = number?.trim() ?? '';
    if (phone.isEmpty) return;
    final uri = Uri(scheme: 'tel', path: phone);
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Unable to open dialer')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final display = (number?.trim().isNotEmpty == true)
        ? number!.trim()
        : l10n.na;
    final canCall = number?.trim().isNotEmpty == true;

    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text('$name :'),
      subtitle: Text(display),
      trailing: IconButton(
        tooltip: l10n.call,
        onPressed: canCall ? () => _dial(context) : null,
        icon: const Icon(Icons.call_outlined),
      ),
    );
  }
}
