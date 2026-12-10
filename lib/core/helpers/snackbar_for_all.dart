import 'package:material_ui/material_ui.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';

class SnackBarForAll {
  static void showSuccess(BuildContext context, String message) {
    final c = context.appColors;
    _showSnackBar(
      context,
      message,
      c.successContainer,
      c.onSuccessContainer,
      Icons.check_circle_outline_rounded,
    );
  }

  static void showError(BuildContext context, String message) {
    final c = context.appColors;
    _showSnackBar(
      context,
      message,
      c.errorContainer,
      c.onErrorContainer,
      Icons.error_outline_rounded,
    );
  }

  static void _showSnackBar(
    BuildContext context,
    String message,
    Color bgColor,
    Color fgColor,
    IconData icon,
  ) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(icon, color: fgColor, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                message,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: fgColor,
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ),
          ],
        ),
        backgroundColor: bgColor,
        elevation: 0,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: fgColor.withValues(alpha: 0.25)),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
