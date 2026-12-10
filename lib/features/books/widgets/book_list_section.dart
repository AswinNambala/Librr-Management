import 'package:material_ui/material_ui.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/data/models/books/books%20_class.dart';
import 'package:librrr_management/features/books/pages/src_book_profile.dart';
import 'package:librrr_management/features/borrowed%20books/pages/src_borrowed_lists.dart';
import 'package:librrr_management/features/members/pages/src_member_list.dart';
import 'package:librrr_management/features/request%20book/pages/src_list_of_request_book.dart';
import 'package:librrr_management/core/helpers/about_test_style.dart';
import 'package:librrr_management/core/helpers/menu_options.dart';

class BooksListNavSection extends StatelessWidget {
  const BooksListNavSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 38,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _QuickNavChip(
            icon: Icons.bookmark_add_outlined,
            label: 'Requested Books',
            onTap: () => navigateTo(const ListOfRequestBook(), context),
          ),
          const SizedBox(width: 8),
          _QuickNavChip(
            icon: Icons.assignment_returned_outlined,
            label: 'Borrowed Books',
            onTap: () => navigateTo(const BorrowedBooksList(), context),
          ),
          const SizedBox(width: 8),
          _QuickNavChip(
            icon: Icons.groups_outlined,
            label: 'Members List',
            onTap: () => navigateTo(const MemberList(), context),
          ),
        ],
      ),
    );
  }
}

class _QuickNavChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickNavChip({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Material(
      color: c.secondaryContainer,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16, color: c.onSecondaryContainer),
              const SizedBox(width: 6),
              Text(
                label,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: c.onSecondaryContainer,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BookStatusBadge extends StatelessWidget {
  final bool isAvailable;
  const _BookStatusBadge({required this.isAvailable});

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isAvailable ? c.successContainer : c.errorContainer,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isAvailable ? Icons.check_circle_outline_rounded : Icons.block_rounded,
            size: 13,
            color: isAvailable ? c.onSuccessContainer : c.onErrorContainer,
          ),
          const SizedBox(width: 4),
          Text(
            isAvailable ? 'Available' : 'Out of Stock',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color:
                      isAvailable ? c.onSuccessContainer : c.onErrorContainer,
                ),
          ),
        ],
      ),
    );
  }
}

// list of books listing sections
class BooksListingSection extends StatefulWidget {
  final List<BooksClass> fliteredBooks;
  const BooksListingSection({super.key, required this.fliteredBooks});

  @override
  State<BooksListingSection> createState() => _BooksListingSectionState();
}

class _BooksListingSectionState extends State<BooksListingSection> {
  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ListView.separated(
      padding: const EdgeInsets.only(bottom: 16),
      itemCount: widget.fliteredBooks.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final bookData = widget.fliteredBooks[index];
        final bool isAvailable = bookData.numberOfBooks != '0';
        return Material(
          color: isDark ? c.surfaceContainerLow : c.surfaceContainerLowest,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: c.outlineVariant, width: 1),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () {
              navigateTo(
                BooksProfileScreen(bookInfo: bookData, index: index),
                context,
              );
            },
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Container(
                    width: 56,
                    height: 80,
                    decoration: BoxDecoration(
                      color: c.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: c.outlineVariant),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(7),
                      child: bookData.imageBook == null
                          ? Icon(Icons.menu_book_rounded,
                              color: c.onSurfaceVariant, size: 26)
                          : Image.memory(
                              bookData.imageBook!,
                              fit: BoxFit.cover,
                            ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          bookData.booksName,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'by ${bookData.authorName}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 8),
                        _BookStatusBadge(isAvailable: isAvailable),
                      ],
                    ),
                  ),
                  BookOptionsMenu(bookData: bookData, index: index),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// list of books gridview design
Widget booksBuildGridViewBuilder(
    BuildContext context, BooksClass bookInfo, int index) {
  final c = context.appColors;
  final isDark = Theme.of(context).brightness == Brightness.dark;
  final bool isAvailable = bookInfo.numberOfBooks != '0';
  return Material(
    color: isDark ? c.surfaceContainerLow : c.surfaceContainerLowest,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: BorderSide(color: c.outlineVariant, width: 1),
    ),
    child: InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        navigateTo(
          BooksProfileScreen(bookInfo: bookInfo, index: index),
          context,
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: c.surfaceContainerHigh,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(15),
                ),
              ),
              child: bookInfo.imageBook == null
                  ? Icon(Icons.menu_book_rounded,
                      size: 36, color: c.onSurfaceVariant)
                  : ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(15),
                      ),
                      child: Image.memory(bookInfo.imageBook!,
                          fit: BoxFit.cover),
                    ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        bookInfo.booksName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontSize: 14,
                            ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        bookInfo.authorName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 12,
                            ),
                      ),
                    ],
                  ),
                  _BookStatusBadge(isAvailable: isAvailable),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
