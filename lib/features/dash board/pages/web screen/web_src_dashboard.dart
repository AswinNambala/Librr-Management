import 'dart:developer';
import 'package:material_ui/material_ui.dart';
import 'package:hive/hive.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/data/models/books/books%20_class.dart';
import 'package:librrr_management/data/models/borrowed_books/borrowed_book_class.dart';
import 'package:librrr_management/data/models/members/members_class.dart';
import 'package:librrr_management/data/models/requested_books/request_book_class.dart';
import 'package:librrr_management/features/dash%20board/widgets/web_screen_section.dart';
import 'package:librrr_management/features/borrowed%20books/pages/src_borrowed_lists.dart';
import 'package:librrr_management/features/books/pages/src_list_of_books.dart';
import 'package:librrr_management/features/dash%20board/widgets/home_quick_function.dart';
import 'package:librrr_management/features/members/pages/src_membership_plan.dart';
import 'package:librrr_management/features/dash%20board/widgets/home_functions.dart';
import 'package:librrr_management/core/helpers/about_test_style.dart';

class WebDashboardScreen extends StatefulWidget {
  const WebDashboardScreen({super.key});

  @override
  State<WebDashboardScreen> createState() => _WebDashboardScreenState();
}

class _WebDashboardScreenState extends State<WebDashboardScreen> {
  int selectedIndex = 0;
  String? totalBook;
  String? memberCount;
  String? availableBook;
  String? requestedBook;

  @override
  void initState() {
    super.initState();
    log('entered inside web src');
    final bookBox = Hive.box<BooksClass>('booksDetials');
    final borrowedBox = Hive.box<BorrowedBookClass>('borrowedBooks');
    final memberBox = Hive.box<MemberClass>('members');
    final requestBox = Hive.box<RequestBookClass>('requestedBooks');
    final int borrowedBook = borrowedBox.length;
    requestedBook = requestBox.length.toString();
    final int bookLength = bookBox.values.fold(
      0,
      (sum, element) {
        return sum + (int.tryParse(element.numberOfBooks) ?? 0);
      },
    );
    setState(() {
      totalBook = bookLength.toString();
      availableBook = borrowedBook == 0
          ? bookLength.toString()
          : (bookLength - borrowedBook).abs().toString();
      memberCount = memberBox.length.toString();
    });
    log('init of web src is completed');
  }

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Scaffold(
      backgroundColor: c.background,
      appBar: const WebAppbarSection(),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final bool isWide = constraints.maxWidth > 1000;
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WebMenuSection(size: isWide ? 240 : 200),
              Expanded(
                child: SingleChildScrollView(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Dashboard',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 20),
                      GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: isWide ? 4 : 2,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: 1.35,
                        children: [
                          DashBoardContainer(
                            boxColor: c.onPrimaryContainer,
                            iconBgColor: c.primaryContainer,
                            icon: Icons.menu_book_rounded,
                            subHead: 'Total Books',
                            count: totalBook ?? '0',
                          ),
                          DashBoardContainer(
                            boxColor: c.onSecondaryContainer,
                            iconBgColor: c.secondaryContainer,
                            icon: Icons.groups_rounded,
                            subHead: 'Members',
                            count: memberCount ?? '0',
                          ),
                          DashBoardContainer(
                            boxColor: c.onSuccessContainer,
                            iconBgColor: c.successContainer,
                            icon: Icons.check_circle_outline_rounded,
                            subHead: 'Available',
                            count: availableBook ?? '0',
                          ),
                          DashBoardContainer(
                            boxColor: c.onWarningContainer,
                            iconBgColor: c.warningContainer,
                            icon: Icons.bookmark_add_outlined,
                            subHead: 'Requested Books',
                            count: requestedBook ?? '0',
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),
                      Text(
                        'Quick Access',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 16),
                      GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: isWide ? 4 : 2,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: 1.5,
                        children: [
                          QuickContainer(
                            boxColor: c.onSecondaryContainer,
                            iconBgColor: c.secondaryContainer,
                            icon: Icons.workspace_premium_outlined,
                            subHead: 'Membership Plan',
                            navigate: () =>
                                navigateTo(const MembershipPlan(), context),
                          ),
                          QuickContainer(
                            boxColor: c.onPrimaryContainer,
                            iconBgColor: c.primaryContainer,
                            icon: Icons.library_books_outlined,
                            subHead: 'Books List',
                            navigate: () =>
                                navigateTo(const ListOfBooks(), context),
                          ),
                          QuickContainer(
                            boxColor: c.onSuccessContainer,
                            iconBgColor: c.successContainer,
                            icon: Icons.assignment_returned_outlined,
                            subHead: 'Borrowed Books List',
                            navigate: () =>
                                navigateTo(const BorrowedBooksList(), context),
                          ),
                          QuickContainer(
                            boxColor: c.onWarningContainer,
                            iconBgColor: c.warningContainer,
                            icon: Icons.local_library_outlined,
                            subHead: 'Borrowed Books List',
                            navigate: () =>
                                navigateTo(const BorrowedBooksList(), context),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
