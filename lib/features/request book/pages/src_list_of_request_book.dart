import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/features/dash%20board/pages/src_home_page.dart';
import 'package:librrr_management/features/request%20book/provider/request_book_provider.dart';
import 'package:librrr_management/features/request%20book/widgets/requested_books_list.dart';
import 'package:librrr_management/core/helpers/about_test_style.dart';
import 'package:librrr_management/core/helpers/appbar_for_all.dart';
import 'package:librrr_management/core/helpers/bottom_nav_bar.dart';
import 'package:librrr_management/core/helpers/search_text_form_field.dart';

class ListOfRequestBook extends ConsumerStatefulWidget {
  const ListOfRequestBook({super.key});

  @override
  ConsumerState<ListOfRequestBook> createState() => _ListOfRequestBookState();
}

class _ListOfRequestBookState extends ConsumerState<ListOfRequestBook> {
  final TextEditingController searchText = TextEditingController();

  @override
  void initState() {
    super.initState();
    searchText.addListener(() {
      ref.read(requestedSearchQueryProvider.notifier).state = searchText.text;
    });
  }

  @override
  void dispose() {
    searchText.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final fliteredRequestedBooks = ref.watch(filteredRequestedBooksProvider);
    final isGridView = ref.watch(requestedGridViewProvider);
    final bookNo = fliteredRequestedBooks.length.toString();

    return Scaffold(
      backgroundColor: c.background,
      resizeToAvoidBottomInset: false,
      appBar: const AppBarForAll(
        appBarTitle: 'Requested Books',
        navToBorrow: false,
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: 1,
        onTap: (index) => clearNavigateToHome(const DashboardScreen(), context),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '$bookNo requested books',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: c.onSurfaceVariant,
                        fontWeight: FontWeight.w500,
                      ),
                ),
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: c.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: c.outlineVariant),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _ReqToggleBtn(
                        icon: Icons.view_list_rounded,
                        isSelected: !isGridView,
                        onTap: () => ref
                            .read(requestedGridViewProvider.notifier)
                            .state = false,
                      ),
                      const SizedBox(width: 2),
                      _ReqToggleBtn(
                        icon: Icons.grid_view_rounded,
                        isSelected: isGridView,
                        onTap: () => ref
                            .read(requestedGridViewProvider.notifier)
                            .state = true,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            SearchTextFormField(
              searchString: searchText,
              hintText: 'Search books or authors...',
            ),
            const SizedBox(height: 14),
            Expanded(
              child: fliteredRequestedBooks.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.bookmark_add_outlined,
                              size: 48, color: c.outline),
                          const SizedBox(height: 12),
                          Text('No Requested Books',
                              style: Theme.of(context).textTheme.titleMedium),
                        ],
                      ),
                    )
                  : LayoutBuilder(builder: (context, constraints) {
                      int crossAxisCount = 2;
                      double width = constraints.maxWidth;
                      if (width > 1200) {
                        crossAxisCount = 5;
                      } else if (width > 800) {
                        crossAxisCount = 4;
                      } else if (width > 600) {
                        crossAxisCount = 3;
                      }

                      return isGridView
                          ? GridView.builder(
                              padding: const EdgeInsets.only(bottom: 16),
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: crossAxisCount,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                                childAspectRatio: 0.72,
                              ),
                              itemCount: fliteredRequestedBooks.length,
                              itemBuilder: (context, index) {
                                final bookData = fliteredRequestedBooks[index];
                                return requestedBooksBuildGridViewBuilder(
                                    context, bookData);
                              },
                            )
                          : RequestedBooksListingSection(
                              fliteredRequestedBooks: fliteredRequestedBooks);
                    }),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReqToggleBtn extends StatelessWidget {
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;
  const _ReqToggleBtn(
      {required this.icon, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 34,
        height: 32,
        decoration: BoxDecoration(
          color: isSelected ? c.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          size: 18,
          color: isSelected ? c.onPrimary : c.onSurfaceVariant,
        ),
      ),
    );
  }
}
