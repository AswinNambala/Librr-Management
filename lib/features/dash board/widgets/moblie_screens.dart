import 'package:material_ui/material_ui.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/features/about/pages/src_about.dart';
import 'package:librrr_management/features/books/pages/src_list_of_books.dart';
import 'package:librrr_management/features/members/pages/src_member_list.dart';
import 'package:librrr_management/features/members/pages/src_membership_plan.dart';
import 'package:librrr_management/features/qr%20code/pages/qr_code.dart';
import 'package:librrr_management/features/report/pages/src_report.dart';
import 'package:librrr_management/features/request%20book/pages/src_list_of_request_book.dart';
import 'package:librrr_management/features/settings/page/src_setting.dart';
import 'package:librrr_management/core/helpers/about_test_style.dart';

// appbar of mobile screen home page
class MobileAppBar extends StatelessWidget implements PreferredSizeWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;
  const MobileAppBar({super.key, required this.scaffoldKey});

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return AppBar(
      automaticallyImplyLeading: false,
      toolbarHeight: 64,
      backgroundColor: c.surfaceContainer,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 1, color: c.outlineVariant),
      ),
      title: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: c.primary,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              Icons.local_library_rounded,
              color: c.onPrimary,
              size: 20,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Librr Management',
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
        ],
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: c.surfaceContainerHigh,
              shape: BoxShape.circle,
              border: Border.all(color: c.outlineVariant),
            ),
            child: IconButton(
              padding: EdgeInsets.zero,
              onPressed: () => scaffoldKey.currentState!.openDrawer(),
              icon: Icon(Icons.menu_rounded, size: 22, color: c.onSurface),
              splashRadius: 22,
            ),
          ),
        ),
      ],
    );
  }
}

// mobile screen drawer sections of the home page
Widget? mobileScreenDrawer(BuildContext context) {
  final c = context.appColors;
  final List<Map<String, dynamic>> drawerItems = [
    {
      'title': 'Membership Plans',
      'icon': Icons.workspace_premium_outlined,
      'widget': const MembershipPlan(),
    },
    {
      'title': 'Members List',
      'icon': Icons.groups_outlined,
      'widget': const MemberList(),
    },
    {
      'title': 'Books Lists',
      'icon': Icons.menu_book_outlined,
      'widget': const ListOfBooks(),
    },
    {
      'title': 'List of Requested Book',
      'icon': Icons.bookmark_add_outlined,
      'widget': const ListOfRequestBook(),
    },
    {
      'title': 'Report',
      'icon': Icons.bar_chart_rounded,
      'widget': const ReportScreen(),
    },
    {
      'title': 'QR Code',
      'icon': Icons.qr_code_2_rounded,
      'widget': const QrCodeScreen(),
    },
    {
      'title': 'Setting',
      'icon': Icons.settings_outlined,
      'widget': const SettingScreen(),
    },
    {
      'title': 'About',
      'icon': Icons.info_outline_rounded,
      'widget': const AboutScreen(),
    },
  ];

  return Drawer(
    backgroundColor: c.surfaceContainer,
    surfaceTintColor: Colors.transparent,
    shape: const RoundedRectangleBorder(),
    child: SafeArea(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: c.outlineVariant)),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: c.primaryContainer,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.admin_panel_settings_outlined,
                    size: 24,
                    color: c.onPrimaryContainer,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome Admin',
                        style: Theme.of(context).textTheme.titleLarge,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Librr Management',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              itemCount: drawerItems.length,
              separatorBuilder: (_, __) => const SizedBox(height: 4),
              itemBuilder: (context, index) {
                final item = drawerItems[index];
                return ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  leading: Icon(
                    item['icon'] as IconData,
                    color: c.onSurfaceVariant,
                    size: 22,
                  ),
                  title: Text(
                    item['title'] as String,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontSize: 15,
                        ),
                  ),
                  trailing: Icon(
                    Icons.chevron_right_rounded,
                    color: c.outline,
                    size: 20,
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    navigateTo(item['widget'] as Widget, context);
                  },
                );
              },
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: c.outlineVariant)),
            ),
            child: Text(
              'Version 2.0.0',
              style: context.monoStyle.copyWith(fontSize: 12),
            ),
          ),
        ],
      ),
    ),
  );
}
