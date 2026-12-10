import 'package:material_ui/material_ui.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/features/about/pages/src_about.dart';
import 'package:librrr_management/features/books/pages/src_add_book.dart';
import 'package:librrr_management/features/books/pages/src_list_of_books.dart';
import 'package:librrr_management/features/borrowed%20books/pages/src_borrowed_lists.dart';
import 'package:librrr_management/features/dash%20board/pages/web%20screen/web_src_dashboard.dart';
import 'package:librrr_management/features/members/pages/src_add_members.dart';
import 'package:librrr_management/features/members/pages/src_member_list.dart';
import 'package:librrr_management/features/members/pages/src_membership_plan.dart';
import 'package:librrr_management/features/qr%20code/pages/qr_code.dart';
import 'package:librrr_management/features/report/pages/src_report.dart';
import 'package:librrr_management/features/request%20book/pages/src_list_of_request_book.dart';
import 'package:librrr_management/features/settings/page/src_setting.dart';

class WebAppbarSection extends StatelessWidget implements PreferredSizeWidget {
  const WebAppbarSection({super.key});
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
          Text(
            'Librr Management',
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ],
      ),
    );
  }
}

class WebMenuSection extends StatefulWidget {
  final double size;
  const WebMenuSection({super.key, required this.size});

  @override
  State<WebMenuSection> createState() => _WebMenuSectionState();
}

class _WebMenuSectionState extends State<WebMenuSection> {
  final List<Map<String, dynamic>> webMenuItems = [
    {'title': 'Home', 'icon': Icons.dashboard_outlined, 'widget': const WebDashboardScreen()},
    {'title': 'Membership Plans', 'icon': Icons.workspace_premium_outlined, 'widget': const MembershipPlan()},
    {'title': 'Members List', 'icon': Icons.groups_outlined, 'widget': const MemberList()},
    {'title': 'Books Lists', 'icon': Icons.menu_book_outlined, 'widget': const ListOfBooks()},
    {'title': 'List of Requested Book', 'icon': Icons.bookmark_add_outlined, 'widget': const ListOfRequestBook()},
    {'title': 'List of Borrowed Book', 'icon': Icons.assignment_returned_outlined, 'widget': const BorrowedBooksList()},
    {'title': 'Add Book', 'icon': Icons.add_box_outlined, 'widget': const AddBooks()},
    {'title': 'Add Member', 'icon': Icons.person_add_alt_1_outlined, 'widget': const AddMembersSCreen()},
    {'title': 'Setting', 'icon': Icons.settings_outlined, 'widget': const SettingScreen()},
    {'title': 'About', 'icon': Icons.info_outline_rounded, 'widget': const AboutScreen()},
    {'title': 'Report', 'icon': Icons.bar_chart_rounded, 'widget': const ReportScreen()},
    {'title': 'QR Code', 'icon': Icons.qr_code_2_rounded, 'widget': const QrCodeScreen()},
  ];
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Container(
      width: widget.size,
      height: MediaQuery.of(context).size.height,
      decoration: BoxDecoration(
        color: c.surfaceContainer,
        border: Border(right: BorderSide(color: c.outlineVariant, width: 1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
            child: Text(
              'MENU',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    letterSpacing: 1,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              itemCount: webMenuItems.length,
              itemBuilder: (context, index) {
                final isSelected = selectedIndex == index;
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Material(
                    color: isSelected ? c.primaryContainer : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(10),
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                        });
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                webMenuItems[index]['widget'] as Widget,
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 12),
                        child: Row(
                          children: [
                            Icon(
                              webMenuItems[index]['icon'] as IconData,
                              size: 18,
                              color: isSelected
                                  ? c.onPrimaryContainer
                                  : c.onSurfaceVariant,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                webMenuItems[index]['title'] as String,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color: isSelected
                                          ? c.onPrimaryContainer
                                          : c.onSurface,
                                      fontWeight: isSelected
                                          ? FontWeight.w600
                                          : FontWeight.w500,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
