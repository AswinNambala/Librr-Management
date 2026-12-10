import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:librrr_management/core/helpers/appbar_for_all.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/data/models/books/books%20_class.dart';
import 'package:librrr_management/features/books/providers/book_providers.dart';
import 'package:librrr_management/features/books/widgets/profile_history_section.dart';
import 'package:librrr_management/features/borrowed%20books/pages/src_add_borrowed_book.dart';
import 'package:librrr_management/core/helpers/about_test_style.dart';
import 'package:librrr_management/core/helpers/bottom_nav_bar.dart';
import 'package:librrr_management/features/dash%20board/pages/src_home_page.dart';
import 'package:librrr_management/core/helpers/menu_options.dart';

class BooksProfileScreen extends ConsumerStatefulWidget {
  final BooksClass bookInfo;
  final int index;
  const BooksProfileScreen(
      {required this.bookInfo, required this.index, super.key});

  @override
  ConsumerState<BooksProfileScreen> createState() => _BooksProfileScreenState();
}

class _BooksProfileScreenState extends ConsumerState<BooksProfileScreen>
    with TickerProviderStateMixin {
  late TabController tabBarController;

  @override
  void initState() {
    super.initState();
    tabBarController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    tabBarController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final bookHistory =
        ref.watch(bookHistoryProvider(widget.bookInfo.bookShelf));
    final booksBorrowed =
        ref.watch(borrowedBooksForBookProvider(widget.bookInfo.bookShelf));
    final booksInHand = booksBorrowed.asData?.value ?? const [];

    return Scaffold(
      backgroundColor: c.background,
      appBar: AppBarForAll(
        appBarTitle: 'Book Profile',
        navToBorrow: false,
        actions: [
          BookPofileOptionsMenu(
            bookData: widget.bookInfo,
            index: widget.index,
            booksInHand: booksInHand,
          ),
        ],
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: 1,
        onTap: (index) {
          clearNavigateToHome(const DashboardScreen(), context);
        },
      ),
      floatingActionButton: widget.bookInfo.numberOfBooks != "0"
          ? FloatingActionButton.extended(
              onPressed: () {
                navigateTo(
                  AddBorrowedBooks(
                    bookName: widget.bookInfo.booksName,
                    bookId: widget.bookInfo.bookShelf,
                    bookLang: widget.bookInfo.language,
                  ),
                  context,
                );
              },
              backgroundColor: c.primary,
              foregroundColor: c.onPrimary,
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(999),
              ),
              icon: const Icon(Icons.add_rounded),
              label: Text(
                'Borrow Book',
                style: Theme.of(context)
                    .textTheme
                    .labelLarge
                    ?.copyWith(color: c.onPrimary),
              ),
            )
          : null,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final bool isWeb = constraints.maxWidth > 600;
          return Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Column(
              children: [
                BooksProfileSection(
                  bookInfo: widget.bookInfo,
                  isWeb: isWeb,
                  index: widget.index,
                  booksInHand: booksInHand,
                ),
                const SizedBox(height: 18),
                BooksProfileTabBar(tabControl: tabBarController),
                const SizedBox(height: 12),
                Expanded(
                  child: TabBarView(
                    controller: tabBarController,
                    children: [
                      ProfileHistorySection(
                        bookHistory: bookHistory.asData?.value ?? const [],
                      ),
                      ProfileBorrowedSection(
                        borrowedMemebers: booksInHand,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
