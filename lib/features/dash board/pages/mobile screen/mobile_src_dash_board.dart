import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:intl/intl.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/features/notifications/controllers/notifications_utils.dart';
import 'package:librrr_management/data/models/books/books%20_class.dart';
import 'package:librrr_management/data/models/borrowed_books/borrowed_book_class.dart';
import 'package:librrr_management/data/models/members/members_class.dart';
import 'package:librrr_management/data/models/notifications/notification_class.dart';
import 'package:librrr_management/data/models/requested_books/request_book_class.dart';
import 'package:librrr_management/features/dash%20board/widgets/moblie_screens.dart';
import 'package:librrr_management/features/notifications/pages/src_notification_list.dart';
import 'package:librrr_management/features/request%20book/pages/src_request_book.dart';
import 'package:librrr_management/core/helpers/about_test_style.dart';
import 'package:librrr_management/core/helpers/bottom_nav_bar.dart';
import 'package:librrr_management/features/borrowed%20books/pages/src_borrowed_lists.dart';
import 'package:librrr_management/features/books/pages/src_list_of_books.dart';
import 'package:librrr_management/features/dash%20board/widgets/home_quick_function.dart';
import 'package:librrr_management/features/dash%20board/pages/src_home_page.dart';
import 'package:librrr_management/features/members/pages/src_membership_plan.dart';
import 'package:librrr_management/features/dash%20board/widgets/home_functions.dart';

class MobileHomeScreen extends StatefulWidget {
  const MobileHomeScreen({super.key});

  @override
  State<MobileHomeScreen> createState() => _MobileHomeScreenState();
}

class _MobileHomeScreenState extends State<MobileHomeScreen> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  int currentIndex = 1;
  String totalBook = '0';
  String memberCount = '0';
  String availableBook = '0';
  String requestBook = '0';
  final notiBox = Hive.box<NotificationClass>('notifications');

  late final ValueListenable<Box<BooksClass>> _booksListenable;
  late final ValueListenable<Box<BorrowedBookClass>> _borrowedListenable;
  late final ValueListenable<Box<MemberClass>> _membersListenable;
  late final ValueListenable<Box<RequestBookClass>> _requestListenable;

  @override
  void initState() {
    super.initState();
    loadValues();

    _booksListenable = Hive.box<BooksClass>('booksDetials').listenable();
    _borrowedListenable =
        Hive.box<BorrowedBookClass>('borrowedBooks').listenable();
    _membersListenable = Hive.box<MemberClass>('members').listenable();
    _requestListenable =
        Hive.box<RequestBookClass>('requestedBooks').listenable();

    _booksListenable.addListener(loadValues);
    _borrowedListenable.addListener(loadValues);
    _membersListenable.addListener(loadValues);
    _requestListenable.addListener(loadValues);

    initializeNotifications().then((_) async {
      await NotificationsUtils.checkLateReturnsAndExpiredMemberships();
    });
  }

  void loadValues() {
    final bookBox = Hive.box<BooksClass>('booksDetials');
    final borrowedBox = Hive.box<BorrowedBookClass>('borrowedBooks');
    final memberBox = Hive.box<MemberClass>('members');
    final requestBox = Hive.box<RequestBookClass>('requestedBooks');

    final int borrowedBookCount = borrowedBox.length;
    final int bookLength = bookBox.values.fold(
      0,
      (sum, element) => sum + (int.tryParse(element.numberOfBooks) ?? 0),
    );

    if (!mounted) return;
    setState(() {
      totalBook = bookLength.toString();
      availableBook = borrowedBookCount == 0
          ? bookLength.toString()
          : (bookLength - borrowedBookCount).abs().toString();
      memberCount = memberBox.length.toString();
      requestBook = requestBox.length.toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: c.background,
      appBar: MobileAppBar(scaffoldKey: scaffoldKey),
      drawer: mobileScreenDrawer(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome Back, Admin',
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        DateFormat('EEEE, MMMM d, y').format(DateTime.now()),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: c.surfaceContainerHigh,
                        shape: BoxShape.circle,
                        border: Border.all(color: c.outlineVariant),
                      ),
                      child: IconButton(
                        onPressed: () =>
                            navigateTo(const NotificationScreen(), context),
                        icon: Icon(
                          notiBox.isNotEmpty
                              ? Icons.notifications_outlined
                              : Icons.notifications_off_outlined,
                          color: c.onSurface,
                          size: 22,
                        ),
                      ),
                    ),
                    if (notiBox.isNotEmpty)
                      Positioned(
                        top: 8,
                        right: 10,
                        child: Container(
                          width: 9,
                          height: 9,
                          decoration: BoxDecoration(
                            color: c.secondary,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: c.surfaceContainerHigh,
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              'Library Overview',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: DashBoardContainer(
                    icon: Icons.menu_book_rounded,
                    subHead: 'Total Books',
                    boxColor: c.onPrimaryContainer,
                    iconBgColor: c.primaryContainer,
                    count: totalBook,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DashBoardContainer(
                    icon: Icons.groups_rounded,
                    subHead: 'Members',
                    boxColor: c.onSecondaryContainer,
                    iconBgColor: c.secondaryContainer,
                    count: memberCount,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: DashBoardContainer(
                    icon: Icons.check_circle_outline_rounded,
                    subHead: 'Available',
                    boxColor: c.onSuccessContainer,
                    iconBgColor: c.successContainer,
                    count: availableBook,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DashBoardContainer(
                    icon: Icons.bookmark_add_outlined,
                    subHead: 'Requests',
                    boxColor: c.onWarningContainer,
                    iconBgColor: c.warningContainer,
                    count: requestBook,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),
            Text(
              'Quick Access',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: QuickContainer(
                    boxColor: c.onSecondaryContainer,
                    iconBgColor: c.secondaryContainer,
                    icon: Icons.workspace_premium_outlined,
                    subHead: 'Membership Plan',
                    navigate: () => navigateTo(const MembershipPlan(), context),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: QuickContainer(
                    boxColor: c.onPrimaryContainer,
                    iconBgColor: c.primaryContainer,
                    icon: Icons.library_books_outlined,
                    subHead: 'Books List',
                    navigate: () => navigateTo(const ListOfBooks(), context),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: QuickContainer(
                    boxColor: c.onSuccessContainer,
                    iconBgColor: c.successContainer,
                    icon: Icons.post_add_rounded,
                    subHead: 'Request Book',
                    navigate: () =>
                        navigateTo(const RequestBookScreen(), context),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: QuickContainer(
                    boxColor: c.onWarningContainer,
                    iconBgColor: c.warningContainer,
                    icon: Icons.assignment_returned_outlined,
                    subHead: 'Borrowed Books List',
                    navigate: () =>
                        navigateTo(const BorrowedBooksList(), context),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() => currentIndex = index);
          clearNavigateToHome(const DashboardScreen(), context);
        },
      ),
    );
  }

  @override
  void dispose() {
    _booksListenable.removeListener(loadValues);
    _borrowedListenable.removeListener(loadValues);
    _membersListenable.removeListener(loadValues);
    _requestListenable.removeListener(loadValues);
    super.dispose();
  }
}
