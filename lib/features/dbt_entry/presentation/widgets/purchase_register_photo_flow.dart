import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../l10n/app_localizations.dart';

/// Native dialog_add_farmers → CameraViewActivity → optional "add more" loop.
class PurchaseRegisterPhotoFlow {
  PurchaseRegisterPhotoFlow._();

  static Future<void> run({
    required BuildContext context,
    required Future<String?> Function(File file, String totalFarmers) upload,
  }) async {
    final farmers = await _askFarmerCount(context);
    if (farmers == null || !context.mounted) return;

    var totalFarmers = farmers;
    while (context.mounted) {
      final file = await _pickCameraImage();
      if (file == null || !context.mounted) return;

      final error = await upload(file, totalFarmers);
      if (!context.mounted) return;
      if (error != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(error), backgroundColor: Colors.red.shade700),
        );
        return;
      }

      // Native resets TotalFarmers to "0" for additional images.
      totalFarmers = '0';
      final addMore = await _askAddMore(context);
      if (addMore != true || !context.mounted) return;
    }
  }

  static Future<String?> _askFarmerCount(BuildContext context) async {
    final controller = TextEditingController();
    final result = await showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        final dialogL10n = AppLocalizations.of(ctx);
        return AlertDialog(
          title: Text(dialogL10n.purchaseRegister),
          content: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(
              labelText: dialogL10n.noOfFarmers,
              border: const OutlineInputBorder(),
            ),
            autofocus: true,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(dialogL10n.cancel),
            ),
            FilledButton(
              onPressed: () {
                final value = controller.text.trim();
                if (value.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(dialogL10n.pleaseEnterFarmerCount)),
                  );
                  return;
                }
                Navigator.of(ctx).pop(value);
              },
              child: Text(dialogL10n.continueLabel),
            ),
          ],
        );
      },
    );
    controller.dispose();
    return result;
  }

  static Future<bool?> _askAddMore(BuildContext context) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        final dialogL10n = AppLocalizations.of(ctx);
        return AlertDialog(
          title: Text(dialogL10n.addMorePurchaseImages),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(dialogL10n.no),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(dialogL10n.yes),
            ),
          ],
        );
      },
    );
  }

  static Future<File?> _pickCameraImage() async {
    final picker = ImagePicker();
    final xfile = await picker.pickImage(
      source: ImageSource.camera,
      maxWidth: 800,
      maxHeight: 600,
      imageQuality: 85,
      preferredCameraDevice: CameraDevice.front,
    );
    if (xfile == null) return null;
    return File(xfile.path);
  }
}
