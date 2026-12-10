import 'package:material_ui/material_ui.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/features/books/pages/src_add_book.dart';
import 'package:librrr_management/features/request%20book/pages/src_request_book.dart';
import 'package:librrr_management/features/members/pages/src_add_members.dart';
import 'package:librrr_management/features/members/pages/src_membership_plan.dart';
import 'package:librrr_management/core/helpers/about_test_style.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  void _showAddActionSheet(BuildContext context) {
    final c = context.appColors;
    final List<Map<String, dynamic>> addActions = [
      {
        'label': 'Add Book',
        'subtitle': 'Register a new title to the catalog',
        'icon': Icons.menu_book_rounded,
        'bg': c.primaryContainer,
        'fg': c.onPrimaryContainer,
        'widget': const AddBooks(),
      },
      {
        'label': 'Add Member',
        'subtitle': 'Enroll a member with a subscription plan',
        'icon': Icons.person_add_alt_1_rounded,
        'bg': c.secondaryContainer,
        'fg': c.onSecondaryContainer,
        'widget': const AddMembersSCreen(),
      },
      {
        'label': 'Add Request Book',
        'subtitle': 'Log a requested book for stocking',
        'icon': Icons.post_add_rounded,
        'bg': c.warningContainer,
        'fg': c.onWarningContainer,
        'widget': const RequestBookScreen(),
      },
    ];

    void pushScreen(Widget screen) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => screen),
      );
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: c.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: c.outlineVariant,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Choose an Action',
                style: Theme.of(sheetContext).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              ...addActions.map((action) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () {
                      Navigator.pop(sheetContext);
                      pushScreen(action['widget'] as Widget);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: c.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: c.outlineVariant),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: action['bg'] as Color,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              action['icon'] as IconData,
                              color: action['fg'] as Color,
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  action['label'] as String,
                                  style: Theme.of(sheetContext)
                                      .textTheme
                                      .titleMedium,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  action['subtitle'] as String,
                                  style: Theme.of(sheetContext)
                                      .textTheme
                                      .bodySmall,
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.chevron_right_rounded,
                            color: c.onSurfaceVariant,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Container(
      decoration: BoxDecoration(
        color: c.surfaceContainer,
        border: Border(top: BorderSide(color: c.outlineVariant, width: 1)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 72,
          child: Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () => _showAddActionSheet(context),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 44,
                        height: 28,
                        decoration: BoxDecoration(
                          color: c.primary,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Icon(
                          Icons.add_rounded,
                          color: c.onPrimary,
                          size: 20,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Add',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: c.onSurfaceVariant,
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: InkWell(
                  onTap: () => onTap(1),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        currentIndex == 1
                            ? Icons.dashboard_rounded
                            : Icons.dashboard_outlined,
                        color: currentIndex == 1
                            ? c.primary
                            : c.onSurfaceVariant,
                        size: 24,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Dashboard',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: currentIndex == 1
                                  ? c.primary
                                  : c.onSurfaceVariant,
                              fontWeight: currentIndex == 1
                                  ? FontWeight.w600
                                  : FontWeight.w500,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: InkWell(
                  onTap: () => navigateTo(const MembershipPlan(), context),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.workspace_premium_outlined,
                        color: currentIndex == 2
                            ? c.primary
                            : c.onSurfaceVariant,
                        size: 24,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Plan',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: currentIndex == 2
                                  ? c.primary
                                  : c.onSurfaceVariant,
                              fontWeight: currentIndex == 2
                                  ? FontWeight.w600
                                  : FontWeight.w500,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
