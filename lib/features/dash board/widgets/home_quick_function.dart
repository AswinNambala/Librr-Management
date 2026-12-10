import 'package:material_ui/material_ui.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';

class QuickContainer extends StatelessWidget {
  final IconData icon;
  final String subHead;
  final Color? boxColor;
  final Color? iconBgColor;
  final GestureTapCallback navigate;

  const QuickContainer({
    super.key,
    required this.icon,
    required this.boxColor,
    this.iconBgColor,
    required this.subHead,
    required this.navigate,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final Color accent = boxColor ?? c.primary;
    final Color badgeBg = iconBgColor ?? accent.withValues(alpha: 0.14);

    return Material(
      color: Theme.of(context).brightness == Brightness.dark
          ? c.surfaceContainerLow
          : c.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: c.outlineVariant, width: 1),
      ),
      child: InkWell(
        onTap: navigate,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          constraints: const BoxConstraints(minHeight: 112),
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: badgeBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 20, color: accent),
              ),
              const SizedBox(height: 14),
              Text(
                subHead,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
