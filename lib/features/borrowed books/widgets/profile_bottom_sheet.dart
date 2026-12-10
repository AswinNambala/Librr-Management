import 'package:material_ui/material_ui.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/data/models/borrowed_books/borrowed_book_class.dart';
import 'package:librrr_management/features/borrowed%20books/providers/borrowed_book_providers.dart';
import 'package:librrr_management/core/helpers/menu_options.dart';

void borrowedBooksProfileBottomSheet(
    BuildContext context, BorrowedBookClass books, int keyIndex) {
  final c = context.appColors;
  final int? remainDateNullable = borrowedBookRemainingDays(books.returnDate);
  final int remainDate = remainDateNullable ?? 9999;
  final int nRemainingDate = remainDate.abs();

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
              Text(
                'Borrowed Book Details',
                style: Theme.of(sheetContext).textTheme.headlineSmall,
              ),
              const SizedBox(height: 20),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 84,
                    width: 68,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: c.surfaceContainerHigh,
                      border: Border.all(color: c.outlineVariant),
                    ),
                    child: Icon(
                      Icons.menu_book_rounded,
                      size: 32,
                      color: c.onSurfaceVariant,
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
                                books.bookName,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(sheetContext)
                                    .textTheme
                                    .titleLarge,
                              ),
                            ),
                            BorrowedBookOptionsMenu(
                              remainDays: remainDate,
                              borrowedBookData: books,
                              index: keyIndex,
                              closeParentSheetOnReturn: true,
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(books.bookId, style: context.monoStyle),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              const Divider(),
              _BorrowedDetailRow(label: 'Language', value: books.bookLanguage),
              _BorrowedDetailRow(label: 'Member Name', value: books.memberName),
              _BorrowedDetailRow(
                  label: 'Member ID', value: books.memberId, isMono: true),
              _BorrowedDetailRow(label: 'Return Date', value: books.returnDate),
              _BorrowedDetailRow(
                label: 'Remaining Days',
                value: remainDate > 1
                    ? '$remainDate days to return'
                    : '$nRemainingDate days late',
                valueColor: remainDate > 1 ? c.success : c.error,
              ),
            ],
          ),
        ),
      );
    },
  );
}

class _BorrowedDetailRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isMono;
  final Color? valueColor;

  const _BorrowedDetailRow({
    required this.label,
    required this.value,
    this.isMono = false,
    this.valueColor,
  });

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
              style: isMono
                  ? context.monoStyle.copyWith(color: valueColor ?? c.onSurface)
                  : Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(color: valueColor),
            ),
          ),
        ],
      ),
    );
  }
}
