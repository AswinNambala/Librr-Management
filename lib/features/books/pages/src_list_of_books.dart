import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/features/books/providers/book_providers.dart';
import 'package:librrr_management/features/books/widgets/book_add_section.dart';
import 'package:librrr_management/features/books/widgets/book_list_section.dart';
import 'package:librrr_management/core/helpers/about_test_style.dart';
import 'package:librrr_management/core/helpers/appbar_for_all.dart';
import 'package:librrr_management/core/helpers/bottom_nav_bar.dart';
import 'package:librrr_management/features/dash%20board/pages/src_home_page.dart';
import 'package:librrr_management/core/helpers/search_text_form_field.dart';

class ListOfBooks extends ConsumerStatefulWidget {
  const ListOfBooks({super.key});

  @override
  ConsumerState<ListOfBooks> createState() => _ListOfBooksState();
}

class _ListOfBooksState extends ConsumerState<ListOfBooks> {
  final TextEditingController searchText = TextEditingController();

  @override
  void initState() {
    super.initState();
    searchText.addListener(() {
      ref.read(bookSearchQueryProvider.notifier).state = searchText.text;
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
    final fliteredBooks = ref.watch(filteredBooksProvider);
    final isGridView = ref.watch(bookGridViewProvider);
    final bookNo = fliteredBooks.length.toString();

    return Scaffold(
      backgroundColor: c.background,
      appBar: const AppBarForAll(
        appBarTitle: 'Library Books',
        navToBorrow: false,
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: 1,
        onTap: (index) {
          clearNavigateToHome(const DashboardScreen(), context);
        },
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '$bookNo books available',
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
                      _ViewToggleButton(
                        icon: Icons.view_list_rounded,
                        isSelected: !isGridView,
                        onTap: () => ref
                            .read(bookGridViewProvider.notifier)
                            .state = false,
                      ),
                      const SizedBox(width: 2),
                      _ViewToggleButton(
                        icon: Icons.grid_view_rounded,
                        isSelected: isGridView,
                        onTap: () => ref
                            .read(bookGridViewProvider.notifier)
                            .state = true,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            SearchTextFormField(
              hintText: 'Search books, ID...',
              searchString: searchText,
              suffixicons: Icons.tune_rounded,
              suffixOnPress: () => fliterBookByGenre(context, ref),
            ),
            const SizedBox(height: 12),
            const BooksListNavSection(),
            const SizedBox(height: 12),
            Expanded(
              child: LayoutBuilder(builder: (context, constraints) {
                int crossAxisCount = 2;
                double width = constraints.maxWidth;

                if (width > 1200) {
                  crossAxisCount = 5;
                } else if (width > 800) {
                  crossAxisCount = 4;
                } else if (width > 600) {
                  crossAxisCount = 3;
                }

                if (fliteredBooks.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.menu_book_outlined,
                            size: 48, color: c.outline),
                        const SizedBox(height: 12),
                        Text(
                          'No Books available',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                  );
                }

                return isGridView
                    ? GridView.builder(
                        padding: const EdgeInsets.only(bottom: 16),
                        gridDelegate:
                            SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.62,
                        ),
                        itemCount: fliteredBooks.length,
                        itemBuilder: (context, index) {
                          final bookData = fliteredBooks[index];
                          return booksBuildGridViewBuilder(
                              context, bookData, index);
                        },
                      )
                    : BooksListingSection(fliteredBooks: fliteredBooks);
              }),
            ),
          ],
        ),
      ),
    );
  }
}

class _ViewToggleButton extends StatelessWidget {
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _ViewToggleButton({
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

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
