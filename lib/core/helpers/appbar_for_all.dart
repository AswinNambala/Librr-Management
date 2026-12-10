import 'package:material_ui/material_ui.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/features/borrowed%20books/pages/src_borrowed_lists.dart';

class AppBarForAll extends StatelessWidget implements PreferredSizeWidget {
  final String appBarTitle;
  final bool navToBorrow;
  final List<Widget>? actions;

  const AppBarForAll({
    required this.appBarTitle,
    required this.navToBorrow,
    this.actions,
    super.key,
  });

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return AppBar(
      toolbarHeight: 64,
      backgroundColor: c.surfaceContainer,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 1, color: c.outlineVariant),
      ),
      leading: Padding(
        padding: const EdgeInsets.only(left: 8),
        child: IconButton(
          onPressed: () {
            if (navToBorrow) {
              Navigator.of(context).pushReplacement(PageRouteBuilder(
                pageBuilder: (context, anim1, anim2) =>
                    const BorrowedBooksList(),
                transitionDuration: Duration.zero,
                reverseTransitionDuration: Duration.zero,
              ));
            } else {
              Navigator.pop(context);
            }
          },
          icon: Icon(Icons.arrow_back_rounded, color: c.onSurface, size: 24),
          style: IconButton.styleFrom(
            shape: const CircleBorder(),
          ),
        ),
      ),
      title: Text(
        appBarTitle,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.titleLarge,
      ),
      actions: actions,
    );
  }
}
