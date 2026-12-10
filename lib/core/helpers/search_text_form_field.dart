import 'package:material_ui/material_ui.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';

class SearchTextFormField extends StatefulWidget {
  final TextEditingController searchString;
  final IconData? suffixicons;
  final VoidCallback? suffixOnPress;
  final String? hintText;
  const SearchTextFormField({
    super.key,
    required this.searchString,
    this.suffixicons,
    this.hintText,
    this.suffixOnPress,
  });

  @override
  State<SearchTextFormField> createState() => _SearchTextFormFieldState();
}

class _SearchTextFormFieldState extends State<SearchTextFormField> {
  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return TextFormField(
      controller: widget.searchString,
      style: Theme.of(context).textTheme.bodyMedium,
      decoration: InputDecoration(
        filled: true,
        fillColor: c.surfaceContainerLow,
        hintText: widget.hintText,
        hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: c.onSurfaceVariant,
            ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        prefixIcon: Icon(
          Icons.search_rounded,
          size: 22,
          color: c.onSurfaceVariant,
        ),
        suffixIcon: widget.suffixicons != null
            ? IconButton(
                onPressed: widget.suffixOnPress,
                icon: Icon(
                  widget.suffixicons,
                  size: 22,
                  color: c.onSurfaceVariant,
                ),
              )
            : null,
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
          borderSide: BorderSide(color: c.primary, width: 1.5),
        ),
      ),
    );
  }
}
