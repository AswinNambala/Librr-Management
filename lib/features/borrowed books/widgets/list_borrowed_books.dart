import 'package:material_ui/material_ui.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/features/borrowed%20books/controllers/borrowed_book_utils.dart';
import 'package:librrr_management/data/models/borrowed_books/borrowed_book_class.dart';
import 'package:librrr_management/features/borrowed%20books/widgets/profile_bottom_sheet.dart';
import 'package:librrr_management/core/helpers/menu_options.dart';

class _DueStatusPill extends StatelessWidget {
  final int remainingDate;
  const _DueStatusPill({required this.remainingDate});

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final bool isLate = remainingDate < 0;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isLate ? c.errorContainer : c.successContainer,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isLate
                ? Icons.warning_amber_rounded
                : Icons.schedule_rounded,
            size: 13,
            color: isLate ? c.onErrorContainer : c.onSuccessContainer,
          ),
          const SizedBox(width: 4),
          Text(
            isLate ? 'Late' : '$remainingDate days left',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: isLate ? c.onErrorContainer : c.onSuccessContainer,
                ),
          ),
        ],
      ),
    );
  }
}

Widget borrowedBuildGridViewBuilder(
    BuildContext context, BorrowedBookClass borrowedBookInfo, int index) {
  final c = context.appColors;
  final isDark = Theme.of(context).brightness == Brightness.dark;
  final remainingDate = BorrowedBookUtils.borrowedBookRemainingDateCalculate(
      context, borrowedBookInfo);

  return Material(
    color: isDark ? c.surfaceContainerLow : c.surfaceContainerLowest,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: BorderSide(color: c.outlineVariant),
    ),
    child: InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        borrowedBooksProfileBottomSheet(context, borrowedBookInfo, index);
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
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(15)),
              ),
              child: Icon(Icons.menu_book_rounded,
                  size: 36, color: c.onSurfaceVariant),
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
                        borrowedBookInfo.bookName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(fontSize: 14),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        borrowedBookInfo.memberName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(fontSize: 12),
                      ),
                    ],
                  ),
                  _DueStatusPill(remainingDate: remainingDate),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class BorrowedBooksListingSection extends StatefulWidget {
  final List<BorrowedBookClass> fliteredBorrowedBooks;
  const BorrowedBooksListingSection(
      {super.key, required this.fliteredBorrowedBooks});

  @override
  State<BorrowedBooksListingSection> createState() =>
      _BorrowedBooksListingSectionState();
}

class _BorrowedBooksListingSectionState
    extends State<BorrowedBooksListingSection> {
  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ListView.separated(
      padding: const EdgeInsets.only(bottom: 16),
      itemCount: widget.fliteredBorrowedBooks.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final borrowedBookData = widget.fliteredBorrowedBooks[index];
        final remainingDate =
            BorrowedBookUtils.borrowedBookRemainingDateCalculate(
                context, borrowedBookData);

        return Material(
          color: isDark ? c.surfaceContainerLow : c.surfaceContainerLowest,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: c.outlineVariant),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () {
              borrowedBooksProfileBottomSheet(context, borrowedBookData, index);
            },
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: remainingDate < 0
                          ? c.errorContainer
                          : c.primaryContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.menu_book_rounded,
                      color: remainingDate < 0
                          ? c.onErrorContainer
                          : c.onPrimaryContainer,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          borrowedBookData.bookName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          borrowedBookData.memberName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 8),
                        _DueStatusPill(remainingDate: remainingDate),
                      ],
                    ),
                  ),
                  BorrowedBookOptionsMenu(
                    remainDays: remainingDate,
                    borrowedBookData: borrowedBookData,
                    index: index,
                    closeParentSheetOnReturn: false,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
