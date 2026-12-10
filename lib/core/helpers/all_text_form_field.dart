import 'package:material_ui/material_ui.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';

class AllTextFormField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final String? label;
  final bool readOnly;
  final bool isMono;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final VoidCallback? onTap;
  final Widget? suffixIcon;
  final ValueChanged<String>? onChange;

  const AllTextFormField({
    super.key,
    required this.controller,
    this.hint = "",
    this.label,
    this.validator,
    this.readOnly = false,
    this.isMono = false,
    this.keyboardType = TextInputType.text,
    this.onTap,
    this.suffixIcon,
    this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final bool isLocked = readOnly && onTap == null;
    final bool isSelectable = readOnly && onTap != null;

    final Widget? effectiveSuffix = suffixIcon ??
        (isLocked
            ? Icon(Icons.lock_outline_rounded, size: 18, color: c.outline)
            : isSelectable
                ? Icon(Icons.keyboard_arrow_down_rounded,
                    size: 22, color: c.onSurfaceVariant)
                : null);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null && label!.isNotEmpty) ...[
          Text(
            label!,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: c.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 6),
        ],
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          validator: validator,
          readOnly: readOnly,
          onTap: onTap,
          onChanged: onChange,
          style: isMono
              ? context.monoStyle.copyWith(
                  color: isLocked ? c.onSurfaceVariant : c.onSurface,
                )
              : Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: isLocked ? c.onSurfaceVariant : c.onSurface,
                  ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: c.onSurfaceVariant.withValues(alpha: 0.75),
                ),
            suffixIcon: effectiveSuffix,
            filled: true,
            fillColor: isLocked
                ? c.surfaceContainerHigh
                : c.surfaceContainerLowest,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: c.outlineVariant, width: 1),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: c.outlineVariant, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: isLocked ? c.outlineVariant : c.primary,
                width: isLocked ? 1 : 1.5,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: c.error, width: 1),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: c.error, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}
