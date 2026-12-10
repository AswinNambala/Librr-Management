import 'package:material_ui/material_ui.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/features/members/widget/members_profile_container.dart';
import 'package:librrr_management/features/qr%20code/pages/qr_code.dart';
import 'package:librrr_management/core/helpers/about_test_style.dart';

// add members page select member gender
Future<void> addMemberSelectGender(
    BuildContext context, Function(String) onSelected) async {
  final c = context.appColors;
  final selectedGender = await showModalBottomSheet<String>(
    context: context,
    backgroundColor: c.surfaceContainer,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (sheetContext) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: c.outlineVariant,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            const SizedBox(height: 14),
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text('Select Gender',
                    style: Theme.of(sheetContext).textTheme.titleLarge),
              ),
            ),
            const SizedBox(height: 8),
            ListTile(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              title: Text('Male',
                  style: Theme.of(sheetContext).textTheme.bodyLarge),
              onTap: () => Navigator.pop(sheetContext, 'Male'),
            ),
            ListTile(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              title: Text('Female',
                  style: Theme.of(sheetContext).textTheme.bodyLarge),
              onTap: () => Navigator.pop(sheetContext, 'Female'),
            ),
            ListTile(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              title: Text('Other',
                  style: Theme.of(sheetContext).textTheme.bodyLarge),
              onTap: () => Navigator.pop(sheetContext, 'Other'),
            ),
          ],
        ),
      ),
    ),
  );
  if (selectedGender != null) {
    onSelected(selectedGender);
  }
}

// bottom sheet for add members payment sections
Future<bool> bottomsheetforPayment(BuildContext context) async {
  bool returnValue = false;
  final c = context.appColors;
  await showModalBottomSheet(
    isScrollControlled: true,
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    backgroundColor: c.surfaceContainer,
    builder: (sheetContext) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: c.outlineVariant,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'Choose Payment Method',
                style: Theme.of(sheetContext).textTheme.headlineSmall,
              ),
              const SizedBox(height: 20),
              InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () async {
                  final result = await showDialog<bool>(
                    context: sheetContext,
                    builder: (dialogContext) => AlertDialog(
                      title: const Text('Confirm Cash Payment'),
                      content: const Text('Is the cash received?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(dialogContext, false),
                          child: const Text('No'),
                        ),
                        ElevatedButton(
                          onPressed: () => Navigator.pop(dialogContext, true),
                          child: const Text('Yes'),
                        ),
                      ],
                    ),
                  );
                  if (result == true) {
                    returnValue = true;
                  }
                  if (sheetContext.mounted) {
                    Navigator.pop(sheetContext);
                  }
                },
                child: buildPaymentOptionButton(
                  sheetContext,
                  'Cash On Delivery',
                  icon: Icons.payments_outlined,
                ),
              ),
              const SizedBox(height: 12),
              InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () {
                  returnValue = true;
                  Navigator.pop(sheetContext);
                  navigateTo(const QrCodeScreen(), context);
                },
                child: buildPaymentOptionButton(
                  sheetContext,
                  'QR Code',
                  icon: Icons.qr_code_2_rounded,
                ),
              ),
            ],
          ),
        ),
      );
    },
  );

  return returnValue;
}
