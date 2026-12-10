import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/data/models/borrowed_books/borrowed_book_class.dart';
import 'package:librrr_management/features/borrowed%20books/providers/borrowed_book_providers.dart';
import 'package:librrr_management/features/borrowed%20books/widgets/add_borrowed_books.dart';
import 'package:librrr_management/features/borrowed%20books/controllers/borrowed_book_utils.dart';
import 'package:librrr_management/features/borrowed%20books/pages/src_borrowed_lists.dart';
import 'package:librrr_management/core/const_value.dart';
import 'package:librrr_management/core/helpers/all_text_form_field.dart';
import 'package:librrr_management/core/helpers/appbar_for_all.dart';
import 'package:librrr_management/core/helpers/snackbar_for_all.dart';

class AddBorrowedBooks extends ConsumerStatefulWidget {
  final String bookName;
  final String bookId;
  final String bookLang;
  const AddBorrowedBooks({
    super.key,
    required this.bookName,
    required this.bookId,
    required this.bookLang,
  });

  @override
  ConsumerState<AddBorrowedBooks> createState() => _AddBorrowedBooksState();
}

class _AddBorrowedBooksState extends ConsumerState<AddBorrowedBooks> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController brBookId = TextEditingController();
  final TextEditingController brMemberId = TextEditingController();
  final TextEditingController brBookName = TextEditingController();
  final TextEditingController brBookLanguage = TextEditingController();
  final TextEditingController brMemberName = TextEditingController();
  final TextEditingController brMemberVaildity = TextEditingController();
  final TextEditingController brBorrowedDate = TextEditingController();
  final TextEditingController brReturnDate = TextEditingController();

  @override
  void initState() {
    super.initState();
    brBookName.text = widget.bookName;
    brBookId.text = widget.bookId;
    brBookLanguage.text = widget.bookLang;
    brMemberId.text = 'LB';
  }

  @override
  void dispose() {
    brBookId.dispose();
    brMemberId.dispose();
    brBookName.dispose();
    brBookLanguage.dispose();
    brMemberName.dispose();
    brMemberVaildity.dispose();
    brBorrowedDate.dispose();
    brReturnDate.dispose();
    super.dispose();
  }

  void _onMemberIdChanged(String value) {
    final result = ref.read(memberLookupProvider(value.trim()));
    setState(() {
      brMemberName.text = result.name;
      brMemberVaildity.text = result.expireDate;
    });
  }

  Future<void> _onSave() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    if (brBorrowedDate.text.trim().isEmpty) {
      SnackBarForAll.showError(context, 'Select the borrowed date');
      return;
    }

    final newBorrowedBook = BorrowedBookClass(
      brBookId.text.trim(),
      brBookName.text.trim(),
      brBookLanguage.text.trim(),
      brMemberId.text.trim(),
      brMemberName.text.trim(),
      brBorrowedDate.text.trim(),
      brReturnDate.text.trim(),
    );

    final error = await ref
        .read(borrowedBooksListProvider.notifier)
        .addBorrowedBook(newBorrowedBook);
    if (!mounted) return;

    if (error == 'MEMBER_LIMIT_EXCEEDED') {
      BorrowedBookUtils.showNoteMemberValidityExceeded(context);
      return;
    }
    if (error != null) {
      SnackBarForAll.showError(context, error);
      return;
    }

    SnackBarForAll.showSuccess(context, 'Marked as borrowed');
    Navigator.pop(context);
    Navigator.of(context).pushReplacement(PageRouteBuilder(
      pageBuilder: (context, anim1, anim2) => const BorrowedBooksList(),
      transitionDuration: Duration.zero,
      reverseTransitionDuration: Duration.zero,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Scaffold(
      backgroundColor: c.background,
      appBar: const AppBarForAll(
        appBarTitle: 'Issue Book',
        navToBorrow: true,
      ),
      body: LayoutBuilder(builder: (context, constraints) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Book Summary',
                        style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 10),
                    AllTextFormField(
                      controller: brBookId,
                      label: 'Book ID',
                      readOnly: true,
                      isMono: true,
                    ),
                    const SizedBox(height: 12),
                    AllTextFormField(
                      controller: brBookName,
                      label: 'Book Name',
                      readOnly: true,
                    ),
                    const SizedBox(height: 12),
                    AllTextFormField(
                      controller: brBookLanguage,
                      label: 'Language',
                      readOnly: true,
                    ),
                    const SizedBox(height: 22),
                    Text('Member Lookup',
                        style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 10),
                    AllTextFormField(
                      controller: brMemberId,
                      label: 'Member ID',
                      hint: 'Enter member ID',
                      isMono: true,
                      validator: (value) {
                        if (value == null ||
                            value.trim().isEmpty ||
                            value.trim() == 'LB') {
                          return 'Enter a member id';
                        }
                        return null;
                      },
                      onChange: _onMemberIdChanged,
                    ),
                    const SizedBox(height: 12),
                    AllTextFormField(
                      controller: brMemberName,
                      label: 'Member Name',
                      hint: 'Auto-filled from Member ID',
                      readOnly: true,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Member not found';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    AllTextFormField(
                      controller: brMemberVaildity,
                      label: 'Membership Plan Expiry',
                      hint: 'Auto-filled expiry date',
                      readOnly: true,
                    ),
                    const SizedBox(height: 22),
                    Text('Loan Dates',
                        style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 10),
                    AllTextFormField(
                      controller: brBorrowedDate,
                      label: 'Borrowed Date',
                      hint: 'Tap to fill today\'s date',
                      readOnly: true,
                      suffixIcon: Icon(Icons.today_rounded,
                          size: 20, color: c.primary),
                      onTap: () {
                        setState(() {
                          final todaysDate = DateTime.now();
                          final formatter = DateFormat('dd-MM-yyyy');
                          brBorrowedDate.text = formatter.format(todaysDate);
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    AllTextFormField(
                      controller: brReturnDate,
                      label: 'Return Date',
                      hint: 'Select a return date',
                      readOnly: true,
                      suffixIcon: Icon(Icons.calendar_month_outlined,
                          size: 20, color: c.primary),
                      onTap: () {
                        borrowedBookExpireDatePicker(context, brReturnDate);
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Select a date to return book';
                        }
                        if (borrowedReturnDateExceedsMemberExpiry(
                            brReturnDate.text, brMemberVaildity.text)) {
                          return 'Return date should be before members expire date';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 18),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: c.warningContainer,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: c.warning.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.info_outline_rounded,
                                  size: 18, color: c.onWarningContainer),
                              const SizedBox(width: 8),
                              Text(
                                'Library Lending Policy',
                                style: Theme.of(context)
                                    .textTheme
                                    .labelLarge
                                    ?.copyWith(color: c.onWarningContainer),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '• Default borrowing period is $defualtDaysToBorrow days.\n'
                            '• Late return fine is ₹5 per day.\n'
                            '• Damaged books incur the full book price as fine.',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                  color: c.onWarningContainer,
                                  height: 1.5,
                                ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Cancel'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _onSave,
                            child: const Text('Save'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
