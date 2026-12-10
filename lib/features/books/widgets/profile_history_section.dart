import 'package:material_ui/material_ui.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/features/books/controllers/books_utils.dart';
import 'package:librrr_management/data/models/books/books%20_class.dart';
import 'package:librrr_management/data/models/borrowed_books/borrowed_book_class.dart';
import 'package:librrr_management/data/models/finished_books/finished_book_class.dart';
import 'package:librrr_management/core/helpers/menu_options.dart';

class BooksProfileTabBar extends StatelessWidget {
  final TabController tabControl;
  const BooksProfileTabBar({super.key, required this.tabControl});

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: c.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: c.outlineVariant),
      ),
      child: TabBar(
        controller: tabControl,
        dividerColor: Colors.transparent,
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: BoxDecoration(
          color: c.primary,
          borderRadius: BorderRadius.circular(9),
        ),
        labelColor: c.onPrimary,
        unselectedLabelColor: c.onSurfaceVariant,
        labelStyle: Theme.of(context).textTheme.labelLarge,
        unselectedLabelStyle: Theme.of(context).textTheme.labelLarge,
        tabs: const [
          Tab(
            height: 40,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.history_rounded, size: 17),
                SizedBox(width: 6),
                Text('History'),
              ],
            ),
          ),
          Tab(
            height: 40,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.bookmark_outline_rounded, size: 17),
                SizedBox(width: 6),
                Text('Borrowed'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileHistorySection extends StatefulWidget {
  final List<FinishedBookClass> bookHistory;
  const ProfileHistorySection({super.key, required this.bookHistory});

  @override
  State<ProfileHistorySection> createState() => _ProfileHistorySectionState();
}

class _ProfileHistorySectionState extends State<ProfileHistorySection> {
  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    if (widget.bookHistory.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.history_rounded, color: c.outline, size: 42),
            const SizedBox(height: 12),
            Text('No Member', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              'Not any members have read this book',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.only(bottom: 88),
      itemCount: widget.bookHistory.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final bMember = widget.bookHistory[index];
        return Material(
          color: isDark ? c.surfaceContainerLow : c.surfaceContainerLowest,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(color: c.outlineVariant),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () =>
                BooksUtils.booksOpenMembersProfile(bMember.memberId, context),
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              leading: CircleAvatar(
                backgroundColor: c.primaryContainer,
                child: Icon(Icons.person_outline_rounded,
                    color: c.onPrimaryContainer, size: 22),
              ),
              title: Text(bMember.memberName,
                  style: Theme.of(context).textTheme.titleMedium),
              subtitle: Text(bMember.memberId, style: context.monoStyle),
              trailing: Text(
                bMember.bookReturnedDate,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ),
        );
      },
    );
  }
}

class ProfileBorrowedSection extends StatefulWidget {
  final List<BorrowedBookClass> borrowedMemebers;
  const ProfileBorrowedSection({super.key, required this.borrowedMemebers});

  @override
  State<ProfileBorrowedSection> createState() => _ProfileBorrowedSectionState();
}

class _ProfileBorrowedSectionState extends State<ProfileBorrowedSection> {
  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    if (widget.borrowedMemebers.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.bookmark_border_rounded, color: c.outline, size: 42),
            const SizedBox(height: 12),
            Text('No Member Borrowed',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              'Not any members borrowed this book',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.only(bottom: 88),
      itemCount: widget.borrowedMemebers.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final bMember = widget.borrowedMemebers[index];
        return Material(
          color: isDark ? c.surfaceContainerLow : c.surfaceContainerLowest,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(color: c.outlineVariant),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () =>
                BooksUtils.booksOpenMembersProfile(bMember.memberId, context),
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              leading: CircleAvatar(
                backgroundColor: c.secondaryContainer,
                child: Icon(Icons.person_outline_rounded,
                    color: c.onSecondaryContainer, size: 22),
              ),
              title: Text(bMember.memberName,
                  style: Theme.of(context).textTheme.titleMedium),
              subtitle: Text(bMember.memberId, style: context.monoStyle),
              trailing: Text(
                bMember.borrowedDate,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ),
        );
      },
    );
  }
}

class BooksProfileSection extends StatefulWidget {
  final BooksClass bookInfo;
  final int index;
  final bool isWeb;
  final List<BorrowedBookClass> booksInHand;
  const BooksProfileSection({
    super.key,
    required this.bookInfo,
    required this.isWeb,
    required this.booksInHand,
    required this.index,
  });

  @override
  State<BooksProfileSection> createState() => _BooksProfileSectionState();
}

class _BooksProfileSectionState extends State<BooksProfileSection> {
  int booksStock = 0;

  @override
  void initState() {
    super.initState();
    _syncStock();
  }

  @override
  void didUpdateWidget(covariant BooksProfileSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.bookInfo.numberOfBooks != widget.bookInfo.numberOfBooks) {
      _syncStock();
    }
  }

  void _syncStock() {
    booksStock = int.tryParse(widget.bookInfo.numberOfBooks) ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bool isAvailable = booksStock >= 1;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? c.surfaceContainerLow : c.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: c.outlineVariant),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: widget.isWeb ? 140 : 112,
            width: widget.isWeb ? 100 : 80,
            decoration: BoxDecoration(
              color: c.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: c.outlineVariant),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(9),
              child: widget.bookInfo.imageBook != null
                  ? Image.memory(widget.bookInfo.imageBook!, fit: BoxFit.cover)
                  : Icon(Icons.menu_book_rounded,
                      color: c.onSurfaceVariant, size: 36),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.bookInfo.booksName,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  widget.bookInfo.authorName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 6),
                Text(
                  'ID: ${widget.bookInfo.bookShelf}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.monoStyle,
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color:
                            isAvailable ? c.successContainer : c.errorContainer,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            isAvailable
                                ? Icons.check_circle_outline_rounded
                                : Icons.block_rounded,
                            size: 14,
                            color: isAvailable
                                ? c.onSuccessContainer
                                : c.onErrorContainer,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            isAvailable ? 'Available' : 'No Stock',
                            style:
                                Theme.of(context).textTheme.labelSmall?.copyWith(
                                      color: isAvailable
                                          ? c.onSuccessContainer
                                          : c.onErrorContainer,
                                      fontWeight: FontWeight.w600,
                                    ),
                          ),
                        ],
                      ),
                    ),
                    InkWell(
                      borderRadius: BorderRadius.circular(999),
                      onTap: () {
                        booksProfileBottomSheet(context, widget.bookInfo,
                            widget.index, widget.booksInHand);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 5),
                        decoration: BoxDecoration(
                          color: c.surfaceContainerHigh,
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(color: c.outlineVariant),
                        ),
                        child: Text(
                          'View Details',
                          style:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: c.onSurface,
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

void booksProfileBottomSheet(BuildContext context, BooksClass books,
    int keyIndex, List<BorrowedBookClass> booksInHand) {
  final c = context.appColors;
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: c.surfaceContainer,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (sheetContext) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: c.outlineVariant,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              const SizedBox(height: 18),
              Text('Book Details',
                  style: Theme.of(sheetContext).textTheme.headlineSmall),
              const SizedBox(height: 20),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 96,
                    width: 72,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: c.surfaceContainerHigh,
                      border: Border.all(color: c.outlineVariant),
                    ),
                    child: books.imageBook == null
                        ? Icon(Icons.menu_book_rounded,
                            size: 34, color: c.onSurfaceVariant)
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(9),
                            child: Image.memory(books.imageBook!,
                                fit: BoxFit.cover),
                          ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                books.booksName,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(sheetContext)
                                    .textTheme
                                    .titleLarge,
                              ),
                            ),
                            BookPofileOptionsMenu(
                              bookData: books,
                              index: keyIndex,
                              booksInHand: booksInHand,
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(books.bookShelf, style: context.monoStyle),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              const Divider(),
              _DetailRow(label: 'Language', value: books.language),
              _DetailRow(label: 'Author Name', value: books.authorName),
              _DetailRow(label: 'Genre', value: books.booksGenre),
              _DetailRow(
                  label: 'Available Books',
                  value: '${books.numberOfBooks} books'),
              _DetailRow(label: 'Book Price', value: '₹ ${books.booksPrice}'),
            ],
          ),
        ),
      );
    },
  );
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(color: c.onSurfaceVariant),
          ),
          const SizedBox(width: 16),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
        ],
      ),
    );
  }
}
